package edu.iuh.fit.chatbot_service.service;

import jakarta.annotation.PostConstruct;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.ai.document.Document;
import org.springframework.ai.vectorstore.SearchRequest;
import org.springframework.ai.vectorstore.VectorStore;
import org.springframework.core.io.ClassPathResource;
import org.springframework.stereotype.Service;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.util.stream.Collectors;

/**
 * Service RAG (Retrieval-Augmented Generation) cho Grammar docs.
 *
 * Khi khởi động:
 * 1. Đọc file grammar.text từ classpath
 * 2. Tách thành 22 chunk (mỗi cấu trúc ngữ pháp = 1 document)
 * 3. Tìm cục bộ khi chạy Gemini. Chỉ tạo embedding khi bật lại VectorStore.
 *
 * Khi query:
 * - Nhận từ vựng + chủ đề → tìm top-K cấu trúc ngữ pháp phù hợp nhất
 * - Trả về context string để inject vào prompt AI
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class GrammarRAGService {

    private final Optional<VectorStore> vectorStore;
    private final List<Document> cachedGrammarDocs = new ArrayList<>();

    private boolean initialized = false;

    @PostConstruct
    public void init() {
        try {
            loadGrammarDocs();
            initialized = true;
            log.info("✅ GrammarRAGService: Đã nạp {} mục ngữ pháp từ grammar.text", cachedGrammarDocs.size());
        } catch (Exception e) {
            log.error("❌ GrammarRAGService: Lỗi khi nạp grammar.text", e);
        }
    }

    /**
     * Đọc grammar.text, tách thành 22 chunk, embed & lưu Qdrant.
     */
    private void loadGrammarDocs() throws Exception {
        ClassPathResource resource = new ClassPathResource("grammar.text");

        String fullText;
        try (BufferedReader reader = new BufferedReader(
                new InputStreamReader(resource.getInputStream(), StandardCharsets.UTF_8))) {
            fullText = reader.lines().collect(Collectors.joining("\n"));
        }

        // Tách theo pattern "số/" (1/, 2/, ..., 22/)
        String[] chunks = fullText.split("(?m)(?=^\\d+/)");

        List<Document> documents = new ArrayList<>();
        for (String chunk : chunks) {
            String trimmed = chunk.trim();
            if (!trimmed.matches("(?s)^\\d+/.*")) {
                continue;
            }

            // Trích xuất tên ngữ pháp từ dòng đầu
            String firstLine = trimmed.split("\n")[0].trim();
            // Ví dụ: "19/ Tên ngữ pháp: There is/There are"
            String grammarName = firstLine.replaceFirst("^\\d+/\\s*(Tên ngữ pháp:\\s*)?", "").trim();

            // Trích xuất ID
            String idStr = trimmed.split("/")[0].trim();

            Map<String, Object> metadata = new HashMap<>();
            metadata.put("grammarId", idStr);
            metadata.put("grammarName", grammarName);
            metadata.put("source", "grammar.text");

            // Reuse the same Qdrant point when a container restarts with a persistent volume.
            String pointId = UUID.nameUUIDFromBytes(("grammar.text/" + idStr)
                    .getBytes(StandardCharsets.UTF_8)).toString();
            Document doc = new Document(pointId, trimmed, metadata);
            documents.add(doc);
        }

        if (!documents.isEmpty()) {
            cachedGrammarDocs.clear();
            cachedGrammarDocs.addAll(documents);
            vectorStore.ifPresent(store -> store.add(documents));
        } else {
            throw new IllegalStateException("Không tìm thấy cấu trúc ngữ pháp nào trong grammar.text");
        }
    }

    /**
     * Truy vấn Qdrant để lấy top-K cấu trúc ngữ pháp phù hợp với từ vựng + chủ đề.
     *
     * @param word  Từ vựng mục tiêu (vd: "sun", "cat")
     * @param topic Chủ đề (vd: "THE WORLD AROUND US")
     * @param avoidGrammarName Tên ngữ pháp cần tránh (để đa dạng khi bấm "Đổi câu khác")
     * @param topK  Số lượng kết quả trả về
     * @return Chuỗi context chứa các cấu trúc ngữ pháp phù hợp nhất
     */
    public String queryRelevantGrammar(String word, String topic, String avoidGrammarName, int topK) {
        if (!initialized) {
            log.warn("⚠️ GrammarRAGService chưa initialized, trả về empty context");
            return "";
        }

        // Tạo query string kết hợp từ vựng + chủ đề để tìm ngữ pháp phù hợp
        String queryText = String.format(
            "English grammar structure suitable for the word \"%s\" in topic \"%s\". " +
            "Create a simple sentence for children using this word.",
            word, topic
        );

        try {
            List<Document> results = vectorStore.isEmpty()
                    ? localMatches(word, topic)
                    : vectorStore.get().similaritySearch(
                SearchRequest.builder()
                    .query(queryText)
                    .topK(topK + 2) // Lấy thêm để có buffer nếu cần filter
                    .build()
            );

            if (results == null || results.isEmpty()) {
                log.warn("⚠️ Qdrant trả về 0 kết quả cho query: {}", queryText);
                return "";
            }

            // Filter bỏ grammar cần tránh (nếu có)
            List<Document> filtered = results;
            if (avoidGrammarName != null && !avoidGrammarName.isBlank()) {
                final String avoidLower = avoidGrammarName.toLowerCase();
                filtered = results.stream()
                    .filter(doc -> {
                        Object name = doc.getMetadata().get("grammarName");
                        return name == null || !name.toString().toLowerCase().contains(avoidLower);
                    })
                    .limit(topK)
                    .collect(Collectors.toList());

                if (filtered.isEmpty()) {
                    // Nếu filter quá mạnh, dùng lại toàn bộ
                    filtered = results.stream().limit(topK).collect(Collectors.toList());
                }
            } else {
                filtered = results.stream().limit(topK).collect(Collectors.toList());
            }

            // Build context string
            StringBuilder sb = new StringBuilder();
            sb.append("CÁC CẤU TRÚC NGỮ PHÁP PHÙ HỢP NHẤT:\n\n");
            for (Document doc : filtered) {
                sb.append(doc.getText()).append("\n\n");
            }

            log.info("🔍 GrammarRAG: Tìm thấy {} cấu trúc phù hợp cho từ \"{}\"", filtered.size(), word);
            return sb.toString();
        } catch (Exception e) {
            log.error("❌ Lỗi khi query Qdrant:", e);
            return "";
        }
    }

    /**
     * Lấy toàn bộ context (top 3-5 cấu trúc phù hợp nhất).
     */
    // For this small corpus, rank examples locally without spending embedding requests.
    private List<Document> localMatches(String word, String topic) {
        Set<String> terms = Arrays.stream((word + " " + topic).toLowerCase(Locale.ROOT).split("[^a-z]+"))
                .filter(term -> term.length() > 1)
                .collect(Collectors.toSet());
        List<Document> docs = new ArrayList<>(cachedGrammarDocs);
        Collections.shuffle(docs);
        docs.sort(Comparator.comparingInt((Document doc) -> {
            String example = formatCompactEnglishGrammar(doc).toLowerCase(Locale.ROOT);
            return (int) terms.stream().filter(example::contains).count();
        }).reversed());
        return docs;
    }

    public String getGrammarContext(String word, String topic, String avoidGrammarName) {
        return queryRelevantGrammar(word, topic, avoidGrammarName, 5);
    }

    /**
     * Truy vấn Qdrant và chọn ngẫu nhiên các cấu trúc ngữ pháp từ grammar.text
     * để làm phong phú và tự nhiên cho bài hội thoại Vòng Nghe (Pre-A1 Starters).
     *
     * @param words Danh sách từ vựng mục tiêu
     * @param topic Chủ đề bài luyện tập
     * @param count Số lượng cấu trúc ngẫu nhiên cần lấy (mặc định 4)
     * @return Chuỗi mô tả các cấu trúc ngữ pháp được chọn ngẫu nhiên
     */
    public String getRandomGrammarForListening(List<String> words, String topic, int count) {
        int safeCount = Math.max(1, Math.min(count, 6));
        List<Document> candidates = new ArrayList<>();

        if (initialized && vectorStore.isPresent()) {
            String wordsJoined = (words != null && !words.isEmpty()) ? String.join(", ", words) : "everyday objects";
            String safeTopic = (topic != null && !topic.isBlank()) ? topic : "Daily Life";
            String queryText = String.format(
                "Simple Pre-A1 English conversation grammar structures for children talking about %s with words: %s.",
                safeTopic, wordsJoined
            );

            try {
                List<Document> qdrantResults = vectorStore.get().similaritySearch(
                    SearchRequest.builder()
                        .query(queryText)
                        .topK(15)
                        .build()
                );
                if (qdrantResults != null && !qdrantResults.isEmpty()) {
                    candidates.addAll(qdrantResults);
                }
            } catch (Exception e) {
                log.warn("⚠️ GrammarRAGService: Lỗi khi query Qdrant cho Listening, dùng cache grammar.text", e);
            }
        }

        if (candidates.isEmpty() && !cachedGrammarDocs.isEmpty()) {
            candidates.addAll(cachedGrammarDocs);
        }

        if (candidates.isEmpty()) {
            return "";
        }

        // Loại bỏ trùng lặp theo grammarId (nếu có) rồi xáo trộn ngẫu nhiên
        Map<String, Document> uniqueById = new LinkedHashMap<>();
        for (Document doc : candidates) {
            String key = String.valueOf(doc.getMetadata().getOrDefault("grammarId", doc.getText().hashCode()));
            uniqueById.putIfAbsent(key, doc);
        }

        List<Document> pool = new ArrayList<>(uniqueById.values());
        Collections.shuffle(pool);
        List<Document> selected = pool.stream().limit(safeCount).collect(Collectors.toList());

        StringBuilder sb = new StringBuilder();
        for (Document doc : selected) {
            String compactLine = formatCompactEnglishGrammar(doc);
            if (!compactLine.isEmpty()) {
                sb.append("- ").append(compactLine).append("\n");
            }
        }

        log.info("🎲 GrammarRAG: Chọn ngẫu nhiên {} cấu trúc rút gọn từ grammar.text cho Listening", selected.size());
        return sb.toString().trim();
    }

    /**
     * Rút gọn 1 chunk grammar.text thành dạng tiếng Anh súc tích (Tên ngữ pháp + 1 ví dụ ngắn),
     * loại bỏ phần giải thích tiếng Việt để tiết kiệm token và tránh AI sinh nhầm tiếng Việt.
     */
    private String formatCompactEnglishGrammar(Document doc) {
        String raw = doc.getText();
        if (raw == null || raw.isBlank()) return "";

        String grammarName = String.valueOf(doc.getMetadata().getOrDefault("grammarName", "")).trim();
        String exampleLine = "";

        for (String line : raw.split("\n")) {
            String trimmed = line.trim();
            if (trimmed.toLowerCase().startsWith("examples:")) {
                exampleLine = trimmed.replaceFirst("(?i)^examples:\\s*", "").trim();
                // Chỉ lấy tối đa 2 câu ví dụ đầu tiên để tiết kiệm token
                String[] parts = exampleLine.split("(?<=[.!?])\\s+");
                if (parts.length > 2) {
                    exampleLine = parts[0] + " " + parts[1];
                }
                break;
            }
        }

        if (!grammarName.isEmpty() && !exampleLine.isEmpty()) {
            return grammarName + " (e.g. " + exampleLine + ")";
        }
        return !grammarName.isEmpty() ? grammarName : exampleLine;
    }
}
