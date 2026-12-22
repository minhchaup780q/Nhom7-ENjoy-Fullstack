package com.example.learningservice.services;

import com.example.learningservice.dto.SaveAiChallengeRequest;
import com.example.learningservice.dto.SavePracticeCacheRequest;
import com.example.learningservice.dto.TopicWeakWordDetailDto;
import com.example.learningservice.dto.VocabAiChallengeDto;
import com.example.learningservice.dto.VocabStatsResponse;
import com.example.learningservice.entities.PersonalizedPracticeCache;
import com.example.learningservice.entities.UserVocabularyTracking;
import com.example.learningservice.entities.VocabPracticeAiChallenge;
import com.example.learningservice.entities.Vocabulary;
import com.example.learningservice.entities.enums.VocabTrackingStatus;
import com.example.learningservice.repositories.MockVocabularyRepository;
import com.example.learningservice.repositories.PersonalizedPracticeCacheRepository;
import com.example.learningservice.repositories.UserVocabularyTrackingRepository;
import com.example.learningservice.repositories.VocabPracticeAiChallengeRepository;
import com.example.learningservice.repositories.VocabularyRepository;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.*;
import java.util.stream.Collectors;

/**
 * Service xử lý toàn bộ logic tracking và thống kê từ vựng.
 * Được gọi sau khi chấm điểm bài thi xong.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class VocabularyTrackingService {

    private final UserVocabularyTrackingRepository trackingRepository;
    private final MockVocabularyRepository mockVocabularyRepository;
    private final VocabularyRepository vocabularyRepository;
    private final com.example.learningservice.repositories.ExamHistoryRepository examHistoryRepository;
    private final VocabPracticeAiChallengeRepository aiChallengeRepository;
    private final PersonalizedPracticeCacheRepository practiceCacheRepository;
    private final ObjectMapper objectMapper = new ObjectMapper();

    // =========================================================
    // Hàm chính: gọi sau khi nộp bài thi
    // =========================================================

    /**
     * Xử lý cập nhật tracking dựa trên danh sách từ đúng/sai.
     * Quy tắc:
     *  - wrongWords: Nếu từ thuộc 1 topic -> INSERT với WEAK (hoặc cập nhật WEAK nếu đã có).
     *  - correctWords: Nếu từ đã có record trong DB -> cập nhật thành CORRECT.
     *
     * @param userId       ID của user
     * @param wrongWords   Danh sách các từ làm sai
     * @param correctWords Danh sách các từ làm đúng
     * @return Map: topic -> danh sách các từ sai THUỘC topic đó (để hiển thị trên result page)
     */
    @Transactional
    public Map<String, List<String>> processExamResult(
            Long userId,
            List<String> wrongWords,
            List<String> correctWords,
            Map<String, String> wordImages) {
        Map<String, List<String>> wrongByTopic = new LinkedHashMap<>();

        // Tìm trước trong Vocabulary table để lấy ảnh/nghĩa nếu có
        List<String> allCleanWords = wrongWords.stream()
                .map(this::normalize)
                .filter(w -> !w.isEmpty())
                .distinct()
                .toList();

        Map<String, Vocabulary> vocabMap = allCleanWords.isEmpty()
                ? Collections.emptyMap()
                : buildVocabMap(allCleanWords);

        // 1. Xử lý từ sai
        for (String rawWord : wrongWords) {
            String word = mockVocabularyRepository.resolveCanonicalWord(normalize(rawWord));
            if (word.isEmpty()) continue;

            String topic = mockVocabularyRepository.findTopicByWord(word);
            if (topic == null) continue; // Từ không thuộc topic nào -> bỏ qua

            // Ưu tiên ảnh chuẩn của từ vựng trong khóa học (bảng vocabularies), fallback về ảnh từ bài thi nếu thiếu
            String courseImg = vocabMap.containsKey(word) ? vocabMap.get(word).getImageUrl() : null;
            String imgUrl = (courseImg != null && !courseImg.isBlank())
                    ? courseImg
                    : (wordImages != null ? wordImages.get(word) : null);

            // Lưu vào DB
            Optional<UserVocabularyTracking> existing = trackingRepository.findByUserIdAndWord(userId, word);
            if (existing.isPresent()) {
                // Đã có bản ghi -> luôn set về WEAK và reset trạng thái 2 vòng
                UserVocabularyTracking record = existing.get();
                record.setStatus(VocabTrackingStatus.WEAK);
                record.setReadingCompleted(false);
                record.setListeningCompleted(false);
                if (imgUrl != null && !imgUrl.isBlank()) {
                    record.setImageUrl(imgUrl);
                }
                record.setUpdatedAt(LocalDateTime.now());
                trackingRepository.save(record);
            } else {
                // Chưa có -> insert mới
                trackingRepository.save(UserVocabularyTracking.builder()
                        .userId(userId)
                        .word(word)
                        .topic(topic)
                        .imageUrl(imgUrl)
                        .status(VocabTrackingStatus.WEAK)
                        .readingCompleted(false)
                        .listeningCompleted(false)
                        .createdAt(LocalDateTime.now())
                        .updatedAt(LocalDateTime.now())
                        .build());
            }

            // Gom vào map để trả về cho result page
            wrongByTopic.computeIfAbsent(topic, k -> new ArrayList<>()).add(word);
        }

        // 2. Xử lý từ đúng: chỉ cập nhật nếu từ đó ĐÃ CÓ bản ghi (từng sai trước)
        for (String rawWord : correctWords) {
            String word = mockVocabularyRepository.resolveCanonicalWord(normalize(rawWord));
            if (word.isEmpty()) continue;

            trackingRepository.findByUserIdAndWord(userId, word).ifPresent(record -> {
                if (record.getStatus() == VocabTrackingStatus.WEAK) {
                    record.setStatus(VocabTrackingStatus.CORRECT);
                    record.setReadingCompleted(true);
                    record.setListeningCompleted(true);
                    record.setUpdatedAt(LocalDateTime.now());
                    trackingRepository.save(record);
                }
            });
        }

        return wrongByTopic;
    }

    @Transactional
    public Map<String, List<String>> processExamResult(Long userId, List<String> wrongWords, List<String> correctWords) {
        return processExamResult(userId, wrongWords, correctWords, Collections.emptyMap());
    }

    // =========================================================
    // Hàm thống kê cho trang Statistics
    // =========================================================

    /**
     * Lấy tổng hợp thống kê từ vựng và lịch sử 5 bài thi gần nhất của user.
     */
    @Transactional(readOnly = true)
    public VocabStatsResponse getVocabStats(Long userId) {
        try {
            boolean hasVocabTracking = trackingRepository.existsByUserId(userId);
            boolean hasExamHistory = examHistoryRepository.existsByUserId(userId);
            if (!hasVocabTracking && !hasExamHistory) {
                return VocabStatsResponse.builder()
                        .noExamHistory(true)
                        .topics(List.of())
                        .examHistories(List.of())
                        .build();
            }

            if (!hasVocabTracking) {
                // Có exam history nhưng chưa có vocab tracking — chỉ trả dữ liệu biểu đồ
                List<VocabStatsResponse.ExamHistoryStat> onlyHistory = examHistoryRepository
                        .findByUserIdOrderByCompletedAtDesc(userId).stream()
                        .sorted(Comparator.comparing(com.example.learningservice.entities.ExamHistory::getCompletedAt, Comparator.nullsLast(Comparator.naturalOrder())))
                        .map(h -> VocabStatsResponse.ExamHistoryStat.builder()
                                .fullPractice(h.requiresFullPractice())
                                .date(h.getCompletedAt() != null ? String.format("%02d/%02d", h.getCompletedAt().getDayOfMonth(), h.getCompletedAt().getMonthValue()) : "")
                                .listeningScore(h.getPartScoresPayload() != null ? extractScoreFromPayload(h.getPartScoresPayload(), "listening") : 0)
                                .readingScore(h.getPartScoresPayload() != null ? extractScoreFromPayload(h.getPartScoresPayload(), "reading") : 0)
                                .build())
                        .collect(Collectors.toList());
                return VocabStatsResponse.builder()
                        .noExamHistory(false)
                        .topics(List.of())
                        .examHistories(onlyHistory)
                        .build();
            }

            List<Object[]> rows = trackingRepository.findTopicStatsByUserId(userId);

            // Lấy danh sách các từ WEAK để gắn vào mỗi topic và đếm riêng cho từng vòng
            List<UserVocabularyTracking> weakRecords = trackingRepository.findByUserIdAndStatus(userId, VocabTrackingStatus.WEAK);
            Map<String, List<String>> weakWordsByTopic = weakRecords.stream()
                    .collect(Collectors.groupingBy(
                            UserVocabularyTracking::getTopic,
                            Collectors.mapping(UserVocabularyTracking::getWord, Collectors.toList())
                    ));
            Map<String, Integer> readingWeakByTopic = new HashMap<>();
            Map<String, Integer> listeningWeakByTopic = new HashMap<>();
            for (UserVocabularyTracking r : weakRecords) {
                String t = r.getTopic();
                if (!Boolean.TRUE.equals(r.getReadingCompleted())) {
                    readingWeakByTopic.merge(t, 1, Integer::sum);
                }
                if (!Boolean.TRUE.equals(r.getListeningCompleted())) {
                    listeningWeakByTopic.merge(t, 1, Integer::sum);
                }
            }

            List<VocabStatsResponse.TopicStat> stats = rows.stream().map(row -> {
                String topic = (String) row[0];
                int weak = row[1] != null ? ((Number) row[1]).intValue() : 0;
                int correct = row[2] != null ? ((Number) row[2]).intValue() : 0;
                String status;
                if (weak == 0) {
                    status = "Mastered";
                } else if (correct > 0) {
                    status = "Developing";
                } else {
                    status = "Weak";
                }
                List<String> weakWords = weakWordsByTopic.getOrDefault(topic, List.of());
                return VocabStatsResponse.TopicStat.builder()
                        .topicName(topic)
                        .weakCount(weak)
                        .readingWeakCount(readingWeakByTopic.getOrDefault(topic, 0))
                        .listeningWeakCount(listeningWeakByTopic.getOrDefault(topic, 0))
                        .correctCount(correct)
                        .status(status)
                        .weakWords(weakWords)
                        .build();
            }).collect(Collectors.toList());

            // Lấy tất cả lịch sử bài thi theo thứ tự thời gian từ cũ đến mới để vẽ biểu đồ
            List<VocabStatsResponse.ExamHistoryStat> historyStats = examHistoryRepository
                    .findByUserIdOrderByCompletedAtDesc(userId).stream()
                    .sorted(Comparator.comparing(com.example.learningservice.entities.ExamHistory::getCompletedAt, Comparator.nullsLast(Comparator.naturalOrder())))
                    .map(h -> VocabStatsResponse.ExamHistoryStat.builder()
                            .fullPractice(h.requiresFullPractice())
                            .date(h.getCompletedAt() != null ? String.format("%02d/%02d", h.getCompletedAt().getDayOfMonth(), h.getCompletedAt().getMonthValue()) : "")
                            .listeningScore(h.getPartScoresPayload() != null ? extractScoreFromPayload(h.getPartScoresPayload(), "listening") : 0)
                            .readingScore(h.getPartScoresPayload() != null ? extractScoreFromPayload(h.getPartScoresPayload(), "reading") : 0)
                            .build())
                    .collect(Collectors.toList());

            return VocabStatsResponse.builder()
                    .noExamHistory(false)
                    .topics(stats)
                    .examHistories(historyStats)
                    .build();
        } catch (Exception e) {
            log.error("Lỗi khi lấy thống kê từ vựng cho userId={}: {}", userId, e.getMessage(), e);
            throw new RuntimeException("Lỗi khi lấy thống kê từ vựng: " + e.getMessage(), e);
        }
    }

    private int extractScoreFromPayload(String payload, String type) {
        if (payload == null || payload.isEmpty()) return 0;
        try {
            com.fasterxml.jackson.databind.ObjectMapper mapper = new com.fasterxml.jackson.databind.ObjectMapper();
            com.fasterxml.jackson.databind.JsonNode root = mapper.readTree(payload);
            com.fasterxml.jackson.databind.JsonNode typeNode = root.get(type); // "listening" or "reading"
            if (typeNode != null) {
                int score = 0;
                for (int i = 1; i <= 5; i++) {
                    com.fasterxml.jackson.databind.JsonNode partNode = typeNode.get("part" + i + "Correct");
                    if (partNode != null) {
                        score += partNode.asInt();
                    }
                }
                return score;
            }
        } catch (Exception e) {
            log.error("Failed to parse partScoresPayload", e);
        }
        return 0;
    }

    // =========================================================
    // Các hàm phục vụ Luyện tập từ vựng sai theo chủ đề
    // =========================================================

    public List<TopicWeakWordDetailDto> getTopicWeakWords(Long userId, String topicName) {
        return getTopicWeakWords(userId, topicName, null);
    }

    /**
     * Lấy danh sách chi tiết các từ sai của 1 topic kèm metadata hình ảnh, phát âm, nghĩa tiếng Việt.
     * Nếu có truyền round ("READING" | "LISTENING"), chỉ trả về các từ chưa hoàn thành ở vòng đó.
     */
    public List<TopicWeakWordDetailDto> getTopicWeakWords(Long userId, String topicName, String round) {
        boolean isAllTopic = topicName == null || topicName.trim().isEmpty()
                || topicName.equalsIgnoreCase("ALL")
                || topicName.equalsIgnoreCase("Tất cả")
                || topicName.equalsIgnoreCase("Tất cả các chủ đề");

        String normalizedRound = round != null ? round.trim().toUpperCase() : "";
        boolean filterReading = "READING".equals(normalizedRound);
        boolean filterListening = "LISTENING".equals(normalizedRound);

        // 1. Lấy từ trong tracking của user (ưu tiên từ WEAK phát sinh khi làm bài thi)
        List<UserVocabularyTracking> allUserRecords = trackingRepository.findByUserId(userId);
        List<UserVocabularyTracking> scopedRecords = isAllTopic
                ? allUserRecords
                : allUserRecords.stream()
                        .filter(r -> r.getTopic() != null && r.getTopic().equalsIgnoreCase(topicName.trim()))
                        .toList();

        List<UserVocabularyTracking> targetRecords;
        if (filterReading) {
            targetRecords = scopedRecords.stream()
                    .filter(r -> r.getStatus() == VocabTrackingStatus.WEAK && !Boolean.TRUE.equals(r.getReadingCompleted()))
                    .toList();
        } else if (filterListening) {
            targetRecords = scopedRecords.stream()
                    .filter(r -> r.getStatus() == VocabTrackingStatus.WEAK && !Boolean.TRUE.equals(r.getListeningCompleted()))
                    .toList();
        } else {
            List<UserVocabularyTracking> weaks = scopedRecords.stream()
                    .filter(r -> r.getStatus() == VocabTrackingStatus.WEAK)
                    .toList();
            targetRecords = !weaks.isEmpty() ? weaks : scopedRecords;
        }

        List<String> targetWords = new ArrayList<>();
        Map<String, String> trackingImageMap = new HashMap<>();
        Map<String, String> trackingTopicMap = new HashMap<>();

        if (!targetRecords.isEmpty()) {
            for (UserVocabularyTracking r : targetRecords) {
                String w = normalize(r.getWord());
                if (!w.isEmpty() && !targetWords.contains(w)) {
                    targetWords.add(w);
                    if (r.getImageUrl() != null && !r.getImageUrl().isBlank()) {
                        trackingImageMap.put(w, r.getImageUrl());
                    }
                    if (r.getTopic() != null && !r.getTopic().isBlank()) {
                        trackingTopicMap.put(w, r.getTopic());
                    }
                }
            }
        }

        // Chỉ sử dụng dữ liệu thật từ bảng tracking bài thi của user, không nạp data giả
        if (targetWords.isEmpty()) {
            return Collections.emptyList();
        }

        Map<String, Vocabulary> vocabMap = buildVocabMap(targetWords);

        List<TopicWeakWordDetailDto> result = new ArrayList<>();
        long fallbackId = 1000L;
        for (String w : targetWords) {
            Vocabulary entity = vocabMap.get(w);
            String courseImg = entity != null ? entity.getImageUrl() : null;
            String trackingImg = trackingImageMap.get(w);
            // Luôn ưu tiên hình ảnh chuẩn từ khóa học (bảng vocabularies) để tránh ảnh sai sót từ đề thi
            String finalImg = (courseImg != null && !courseImg.isBlank()) ? courseImg : trackingImg;
            String translation = (entity != null && entity.getTranslation() != null && !entity.getTranslation().isBlank())
                    ? entity.getTranslation() : w;
            String audioUrl = entity != null ? entity.getAudioUrl() : null;
            String resolvedTopic = trackingTopicMap.getOrDefault(w, isAllTopic ? "Vocabulary" : topicName);

            result.add(TopicWeakWordDetailDto.builder()
                    .id(entity != null ? entity.getId() : fallbackId++)
                    .word(w)
                    .translation(translation)
                    .imageUrl(finalImg)
                    .audioUrl(audioUrl)
                    .topic(resolvedTopic)
                    .build());
        }
        return result;
    }

    @Transactional
    public boolean completePracticeWord(Long userId, String word, String topic) {
        return completePracticeWord(userId, word, topic, null);
    }

    /**
     * Đánh dấu hoàn thành luyện tập cho 1 từ vựng (tách riêng READING / LISTENING).
     * Chỉ chuyển status sang CORRECT khi cả 2 vòng (hoặc chế độ tổng hợp không truyền round) đã hoàn thành.
     */
    @Transactional
    public boolean completePracticeWord(Long userId, String word, String topic, String round) {
        String cleanWord = normalize(word);
        if (cleanWord.isEmpty()) return false;

        String normalizedRound = round != null ? round.trim().toUpperCase() : "";
        boolean isReading = "READING".equals(normalizedRound);
        boolean isListening = "LISTENING".equals(normalizedRound);

        Optional<UserVocabularyTracking> recordOpt = trackingRepository.findByUserIdAndWord(userId, cleanWord);
        if (recordOpt.isPresent()) {
            UserVocabularyTracking record = recordOpt.get();
            if (isReading) {
                record.setReadingCompleted(true);
            } else if (isListening) {
                record.setListeningCompleted(true);
            } else {
                record.setReadingCompleted(true);
                record.setListeningCompleted(true);
            }

            if (Boolean.TRUE.equals(record.getReadingCompleted()) && Boolean.TRUE.equals(record.getListeningCompleted())) {
                record.setStatus(VocabTrackingStatus.CORRECT);
            }
            record.setUpdatedAt(LocalDateTime.now());
            trackingRepository.save(record);
            return true;
        } else {
            String resolvedTopic = (topic != null && !topic.isBlank()) ? topic : mockVocabularyRepository.findTopicByWord(cleanWord);
            if (resolvedTopic != null) {
                boolean readDone = isReading || !isListening;
                boolean listenDone = isListening || !isReading;
                trackingRepository.save(UserVocabularyTracking.builder()
                        .userId(userId)
                        .word(cleanWord)
                        .topic(resolvedTopic)
                        .readingCompleted(readDone)
                        .listeningCompleted(listenDone)
                        .status((readDone && listenDone) ? VocabTrackingStatus.CORRECT : VocabTrackingStatus.WEAK)
                        .createdAt(LocalDateTime.now())
                        .updatedAt(LocalDateTime.now())
                        .build());
                return true;
            }
        }
        return false;
    }

    /**
     * Lấy câu hỏi ngữ pháp AI đã lưu cho từ vựng của user (nếu force=false).
     */
    public VocabAiChallengeDto getAiChallenge(Long userId, String word, boolean force) {
        if (force) return null;
        String cleanWord = normalize(word);
        return aiChallengeRepository.findFirstByUserIdAndWordOrderByUpdatedAtDesc(userId, cleanWord)
                .map(VocabAiChallengeDto::fromEntity)
                .orElse(null);
    }

    /**
     * Lưu hoặc cập nhật câu hỏi ngữ pháp AI sinh ra cho từ vựng của user.
     */
    @Transactional
    public VocabAiChallengeDto saveAiChallenge(SaveAiChallengeRequest req) {
        if (req == null || req.getUserId() == null || req.getWord() == null) return null;

        String cleanWord = normalize(req.getWord());
        Optional<VocabPracticeAiChallenge> existingOpt = aiChallengeRepository.findFirstByUserIdAndWordOrderByUpdatedAtDesc(req.getUserId(), cleanWord);

        String optionsJson = "[]";
        if (req.getOptions() != null) {
            try {
                optionsJson = objectMapper.writeValueAsString(req.getOptions());
            } catch (Exception ignored) {
            }
        }

        String blanksJson = "[]";
        if (req.getBlanks() != null) {
            try {
                blanksJson = objectMapper.writeValueAsString(req.getBlanks());
            } catch (Exception ignored) {
            }
        }

        VocabPracticeAiChallenge challenge = existingOpt.orElseGet(() -> VocabPracticeAiChallenge.builder()
                .userId(req.getUserId())
                .word(cleanWord)
                .createdAt(LocalDateTime.now())
                .build());

        challenge.setTopic(req.getTopic());
        challenge.setGrammarName(req.getGrammarName());
        challenge.setSentence(req.getSentence());
        challenge.setBlanksJson(blanksJson);
        challenge.setOptionsJson(optionsJson);
        challenge.setCorrectAnswer(req.getCorrectAnswer());
        challenge.setTranslation(req.getTranslation());
        challenge.setHint(req.getHint());
        challenge.setUpdatedAt(LocalDateTime.now());

        VocabPracticeAiChallenge saved = aiChallengeRepository.save(challenge);
        return VocabAiChallengeDto.fromEntity(saved);
    }

    /**
     * Lấy cache bài tập Vòng Đọc / Vòng Nghe đã lưu trong DB.
     */
    public String getPracticeCache(Long userId, String roundType, String wordsKey) {
        if (userId == null || roundType == null || wordsKey == null) return null;
        return practiceCacheRepository
                .findByUserIdAndRoundTypeAndWordsKey(userId, roundType.trim().toUpperCase(), wordsKey.trim().toLowerCase())
                .map(PersonalizedPracticeCache::getPayloadJson)
                .orElse(null);
    }

    /**
     * Lưu hoặc cập nhật cache bài tập Vòng Đọc / Vòng Nghe vào DB.
     */
    @Transactional
    public boolean savePracticeCache(SavePracticeCacheRequest req) {
        if (req == null || req.getUserId() == null || req.getRoundType() == null
                || req.getWordsKey() == null || req.getPayloadJson() == null) {
            return false;
        }
        String normalizedRound = req.getRoundType().trim().toUpperCase();
        String normalizedKey = req.getWordsKey().trim().toLowerCase();

        PersonalizedPracticeCache cache = practiceCacheRepository
                .findByUserIdAndRoundTypeAndWordsKey(req.getUserId(), normalizedRound, normalizedKey)
                .orElseGet(() -> PersonalizedPracticeCache.builder()
                        .userId(req.getUserId())
                        .roundType(normalizedRound)
                        .wordsKey(normalizedKey)
                        .createdAt(LocalDateTime.now())
                        .build());

        cache.setTopic(req.getTopic());
        cache.setPayloadJson(req.getPayloadJson());
        cache.setUpdatedAt(LocalDateTime.now());
        practiceCacheRepository.save(cache);
        return true;
    }

    // =========================================================
    // Trích xuất từ vựng từ bài thi (gọi sau khi score xong)
    // =========================================================

    /**
     * Trích xuất từ vựng làm SAI từ Listening Part 2 (keyword).
     */
    public void extractListeningPart2(
            com.fasterxml.jackson.databind.JsonNode part,
            java.util.List<com.example.learningservice.dto.ExamSubmitRequest.PartAnswer> userAnswers,
            List<String> wrongWords, List<String> correctWords,
            Map<String, String> wordImages) {

        if (part == null || part.isMissingNode() || userAnswers == null) return;
        String partImg = part.path("img_url").asText("").trim();
        com.fasterxml.jackson.databind.JsonNode questions = part.path("questions");
        int ansIdx = 0;
        for (com.fasterxml.jackson.databind.JsonNode q : questions) {
            if (!q.path("is_example").asBoolean(false)) {
                String expected = normalize(q.path("keyword").asText(""));
                if (!expected.isEmpty()) {
                    if (wordImages != null && !partImg.isEmpty()) {
                        wordImages.put(expected, partImg);
                    }
                    if (ansIdx < userAnswers.size()) {
                        String given = normalize(userAnswers.get(ansIdx).getAnswer());
                        if (expected.equals(given)) correctWords.add(expected);
                        else wrongWords.add(expected);
                        ansIdx++;
                    } else {
                        wrongWords.add(expected);
                    }
                }
            }
        }
    }

    public void extractListeningPart2(
            com.fasterxml.jackson.databind.JsonNode part,
            java.util.List<com.example.learningservice.dto.ExamSubmitRequest.PartAnswer> userAnswers,
            List<String> wrongWords, List<String> correctWords) {
        extractListeningPart2(part, userAnswers, wrongWords, correctWords, null);
    }

    /**
     * Trích xuất từ vựng làm SAI từ Listening Part 4 (màu sắc).
     */
    public void extractListeningPart4(
            com.fasterxml.jackson.databind.JsonNode part,
            List<com.example.learningservice.dto.ExamSubmitRequest.PartAnswer> userAnswers,
            List<String> wrongWords, List<String> correctWords,
            Map<String, String> wordImages) {

        if (part == null || part.isMissingNode() || userAnswers == null) return;
        String partImg = part.path("img_url").asText("").trim();
        com.fasterxml.jackson.databind.JsonNode coords = part.path("coordinates");
        int ansIdx = 0;
        for (com.fasterxml.jackson.databind.JsonNode c : coords) {
            if (!c.path("is_example").asBoolean(false)) {
                String expected = normalize(c.path("word").asText(""));
                if (!expected.isEmpty()) {
                    if (wordImages != null && !partImg.isEmpty()) {
                        wordImages.put(expected, partImg);
                    }
                    if (ansIdx < userAnswers.size()) {
                        String given = normalize(userAnswers.get(ansIdx).getAnswer());
                        if (expected.equals(given)) correctWords.add(expected);
                        else wrongWords.add(expected);
                        ansIdx++;
                    } else {
                        wrongWords.add(expected);
                    }
                }
            }
        }
    }

    public void extractListeningPart4(
            com.fasterxml.jackson.databind.JsonNode part,
            List<com.example.learningservice.dto.ExamSubmitRequest.PartAnswer> userAnswers,
            List<String> wrongWords, List<String> correctWords) {
        extractListeningPart4(part, userAnswers, wrongWords, correctWords, null);
    }

    /**
     * Trích xuất từ vựng từ Reading Part 1 (từ cuối câu - keyword mô tả).
     * Câu dạng: "This is a cat." -> từ cuối là "cat."
     */
    public void extractReadingPart1(
            com.fasterxml.jackson.databind.JsonNode part,
            List<com.example.learningservice.dto.ExamSubmitRequest.PartAnswer> userAnswers,
            List<String> wrongWords, List<String> correctWords,
            Map<String, String> wordImages) {

        if (part == null || part.isMissingNode() || !part.isArray() || userAnswers == null) return;
        int ansIdx = 0;
        for (com.fasterxml.jackson.databind.JsonNode q : part) {
            if (!q.path("is_example").asBoolean(false)) {
                String question = q.path("question").asText("").trim();
                String expectedStatus = normalize(q.path("status").asText(""));
                String qImg = q.path("img_url").asText("").trim();
                if (qImg.isEmpty()) {
                    qImg = q.path("image_url").asText("").trim();
                }
                // Lấy từ cuối câu làm keyword
                String lastWord = extractLastWord(question);
                if (!lastWord.isEmpty()) {
                    if (wordImages != null && !qImg.isEmpty()) {
                        wordImages.put(lastWord, qImg);
                    }
                    if (ansIdx < userAnswers.size()) {
                        String givenStatus = normalize(userAnswers.get(ansIdx).getAnswer());
                        if (expectedStatus.equals(givenStatus)) correctWords.add(lastWord);
                        else wrongWords.add(lastWord);
                        ansIdx++;
                    } else {
                        wrongWords.add(lastWord);
                    }
                }
            }
        }
    }

    public void extractReadingPart1(
            com.fasterxml.jackson.databind.JsonNode part,
            List<com.example.learningservice.dto.ExamSubmitRequest.PartAnswer> userAnswers,
            List<String> wrongWords, List<String> correctWords) {
        extractReadingPart1(part, userAnswers, wrongWords, correctWords, null);
    }

    /**
     * Trích xuất từ vựng từ Reading Part 3 (gõ từ đúng).
     */
    public void extractReadingPart3(
            com.fasterxml.jackson.databind.JsonNode part,
            List<com.example.learningservice.dto.ExamSubmitRequest.PartAnswer> userAnswers,
            List<String> wrongWords, List<String> correctWords,
            Map<String, String> wordImages) {

        if (part == null || part.isMissingNode() || !part.isArray() || userAnswers == null) return;
        int ansIdx = 0;
        for (com.fasterxml.jackson.databind.JsonNode q : part) {
            if (!q.path("is_example").asBoolean(false)) {
                String expected = normalize(q.path("word").asText(""));
                String qImg = q.path("img_url").asText("").trim();
                if (qImg.isEmpty()) {
                    qImg = q.path("image_url").asText("").trim();
                }
                if (!expected.isEmpty()) {
                    if (wordImages != null && !qImg.isEmpty()) {
                        wordImages.put(expected, qImg);
                    }
                    if (ansIdx < userAnswers.size()) {
                        String given = normalize(userAnswers.get(ansIdx).getAnswer());
                        if (expected.equals(given)) correctWords.add(expected);
                        else wrongWords.add(expected);
                        ansIdx++;
                    } else {
                        wrongWords.add(expected);
                    }
                }
            }
        }
    }

    public void extractReadingPart3(
            com.fasterxml.jackson.databind.JsonNode part,
            List<com.example.learningservice.dto.ExamSubmitRequest.PartAnswer> userAnswers,
            List<String> wrongWords, List<String> correctWords) {
        extractReadingPart3(part, userAnswers, wrongWords, correctWords, null);
    }

    /**
     * Trích xuất từ vựng từ Reading Part 4 (điền từ vào đoạn văn).
     */
    public void extractReadingPart4(
            com.fasterxml.jackson.databind.JsonNode part,
            List<com.example.learningservice.dto.ExamSubmitRequest.PartAnswer> userAnswers,
            List<String> wrongWords, List<String> correctWords,
            Map<String, String> wordImages) {

        if (part == null || part.isMissingNode() || userAnswers == null) return;

        // Trích xuất hình ảnh từ danh sách options nếu có
        com.fasterxml.jackson.databind.JsonNode options = part.path("options");
        if (options.isArray() && wordImages != null) {
            for (com.fasterxml.jackson.databind.JsonNode opt : options) {
                String optWord = normalize(opt.path("word").asText(""));
                String optImg = opt.path("img_url").asText("").trim();
                if (optImg.isEmpty()) {
                    optImg = opt.path("image_url").asText("").trim();
                }
                if (!optWord.isEmpty() && !optImg.isEmpty()) {
                    wordImages.put(optWord, optImg);
                }
            }
        }

        com.fasterxml.jackson.databind.JsonNode answers = part.path("answers");
        for (com.fasterxml.jackson.databind.JsonNode ans : answers) {
            int pos = ans.path("position").asInt(0);
            String expected = normalize(ans.path("word").asText(""));
            if (expected.isEmpty()) continue;
            boolean found = false;
            for (com.example.learningservice.dto.ExamSubmitRequest.PartAnswer ua : userAnswers) {
                if (ua.getPosition() != null && ua.getPosition() == pos) {
                    String given = normalize(ua.getAnswer());
                    if (expected.equals(given)) correctWords.add(expected);
                    else wrongWords.add(expected);
                    found = true;
                    break;
                }
            }
            if (!found) wrongWords.add(expected);
        }
    }

    public void extractReadingPart4(
            com.fasterxml.jackson.databind.JsonNode part,
            List<com.example.learningservice.dto.ExamSubmitRequest.PartAnswer> userAnswers,
            List<String> wrongWords, List<String> correctWords) {
        extractReadingPart4(part, userAnswers, wrongWords, correctWords, null);
    }


    // =========================================================
    // Helper
    // =========================================================

    /**
     * Tra cứu bảng vocabularies (khóa học), ưu tiên bản ghi có imageUrl hợp lệ khi trùng từ.
     */
    private Map<String, Vocabulary> buildVocabMap(Collection<String> words) {
        List<Vocabulary> vocabEntities = vocabularyRepository.findByWordInIgnoreCase(words);
        return vocabEntities.stream().collect(Collectors.toMap(
                v -> normalize(v.getWord()),
                v -> v,
                (a, b) -> {
                    boolean aHasImg = a.getImageUrl() != null && !a.getImageUrl().isBlank();
                    boolean bHasImg = b.getImageUrl() != null && !b.getImageUrl().isBlank();
                    if (!aHasImg && bHasImg) return b;
                    return a;
                }
        ));
    }

    private String normalize(String s) {
        if (s == null) return "";
        return s.trim().toLowerCase()
                .replaceAll("[.,!?;:\"]$", "") // bỏ dấu câu cuối
                .trim();
    }

    /** Lấy từ cuối cùng trong câu, loại bỏ dấu câu */
    private String extractLastWord(String sentence) {
        if (sentence == null || sentence.isBlank()) return "";
        String[] tokens = sentence.trim().split("\\s+");
        if (tokens.length == 0) return "";
        return normalize(tokens[tokens.length - 1]);
    }
}
