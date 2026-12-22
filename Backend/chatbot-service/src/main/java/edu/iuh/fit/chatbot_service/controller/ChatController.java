package edu.iuh.fit.chatbot_service.controller;

import edu.iuh.fit.chatbot_service.dto.ApiResponse;
import edu.iuh.fit.chatbot_service.dto.ChatRequest;
import edu.iuh.fit.chatbot_service.dto.ChatResponse;
import edu.iuh.fit.chatbot_service.dto.GrammarChallengeRequest;
import edu.iuh.fit.chatbot_service.dto.ParentInsightRequest;
import edu.iuh.fit.chatbot_service.service.ChatService;
import edu.iuh.fit.chatbot_service.service.GrammarChallengeService;
import edu.iuh.fit.chatbot_service.service.GrammarRAGService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.bind.annotation.*;

import java.util.Arrays;
import java.util.Collections;
import java.util.List;

@RestController
@RequestMapping("/api/v1/chatbot")
@RequiredArgsConstructor
public class ChatController {

    @ExceptionHandler(ResponseStatusException.class)
    public ResponseEntity<ApiResponse<Void>> aiError(ResponseStatusException error) {
        return ResponseEntity.status(error.getStatusCode())
                .body(ApiResponse.error(error.getStatusCode().value(), error.getReason()));
    }

    private final ChatService chatService;
    private final GrammarChallengeService grammarChallengeService;
    private final GrammarRAGService grammarRAGService;

    /**
     * Endpoint nhận request dạng JSON, trả về kết quả AI
     */
    @PostMapping("/ask")
    public ResponseEntity<ApiResponse<ChatResponse>> ask(@RequestBody ChatRequest request) {
        String message = request.message();
        String context = request.context();
        String reply = chatService.generateResponse(message, context);

        ChatResponse response = ChatResponse.builder()
                .reply(reply)
                .userId(request.userId())
                .conversationId(request.conversationId())
                .build();

        return ResponseEntity.ok(ApiResponse.success(response));
    }

    /**
     * Endpoint nhận text thuần túy trực tiếp, trả về text kết quả thuần túy
     */
    @PostMapping(value = "/generate", consumes = "text/plain", produces = "text/plain;charset=UTF-8")
    public ResponseEntity<String> generateText(@RequestBody String prompt) {
        String reply = chatService.generateResponse(prompt, null);
        return ResponseEntity.ok(reply);
    }

    /**
     * [RAG] Endpoint sinh câu thử thách ngữ pháp từ grammar.text + AI.
     * Frontend chỉ cần gửi {word, topic} — backend tự RAG + generate.
     *
     * Response: JSON string chứa fullSentence, grammarPart, options, translation...
     * Frontend sẽ parse JSON này và tự hole-punch.
     */
    @PostMapping("/grammar-challenge")
    public ResponseEntity<ApiResponse<ChatResponse>> grammarChallenge(@RequestBody GrammarChallengeRequest request) {
        String result = grammarChallengeService.generateGrammarChallenge(
                request.word(),
                request.topic(),
                request.avoidGrammarName()
        );

        ChatResponse response = ChatResponse.builder()
                .reply(result)
                .build();

        return ResponseEntity.ok(ApiResponse.success(response));
    }

    /**
     * [RAG] Lấy ngẫu nhiên các cấu trúc ngữ pháp từ grammar.text
     * để áp dụng vào bài hội thoại Vòng Nghe.
     */
    @GetMapping("/grammar-random")
    public ResponseEntity<ApiResponse<ChatResponse>> randomGrammar(
            @RequestParam(required = false, defaultValue = "") String topic,
            @RequestParam(required = false, defaultValue = "") String words,
            @RequestParam(required = false, defaultValue = "4") int count
    ) {
        List<String> wordList = (words != null && !words.isBlank())
                ? Arrays.stream(words.split(","))
                        .map(String::trim)
                        .filter(s -> !s.isEmpty())
                        .toList()
                : Collections.emptyList();

        String grammarContext = grammarRAGService.getRandomGrammarForListening(wordList, topic, count);

        return ResponseEntity.ok(ApiResponse.success(
                ChatResponse.builder().reply(grammarContext).build()
        ));
    }

    /**
     * Sinh nhận xét tuần và gợi ý đồng hành tại nhà cho Phụ huynh dựa trên dữ liệu học của bé.
     */
    @PostMapping("/parent-insight")
    public ResponseEntity<ApiResponse<ChatResponse>> parentInsight(@RequestBody ParentInsightRequest request) {
        String childName = (request.childName() != null && !request.childName().isBlank())
                ? request.childName()
                : "Bé";
        String weakTopicsStr = (request.weakTopics() != null && !request.weakTopics().isEmpty())
                ? String.join(", ", request.weakTopics())
                : "Chưa có";
        String weakWordsStr = (request.weakWords() != null && !request.weakWords().isEmpty())
                ? String.join(", ", request.weakWords())
                : "Chưa có";
        String examStr = (request.latestExamSummary() != null && !request.latestExamSummary().isBlank())
                ? request.latestExamSummary()
                : "Chưa có bài thi gần đây";

        String systemPrompt = """
                Bạn là cố vấn giáo dục tiếng Anh Cambridge Pre-A1 Starters của nền tảng ENjoy.
                Hãy viết nhận xét ngắn gọn, ấm áp, tích cực và thực tế cho PHỤ HUYNH bằng 100% tiếng Việt có dấu.
                CHỈ trả về JSON thuần túy (không markdown code fence) theo đúng cấu trúc:
                {
                  "strengths": "1-2 câu khen ngợi điểm mạnh dựa trên streak, thời gian học, bài đã xong",
                  "improvements": "1-2 câu chỉ ra chủ đề/từ vựng bé cần chú ý thêm",
                  "homeActivities": ["Gợi ý 1 (5-10 phút tại nhà)", "Gợi ý 2 (5-10 phút tại nhà)"]
                }
                """;

        String userPrompt = String.format(
                "Học sinh: %s | Streak: %d ngày | Thời gian học 7 ngày: %d phút | Bài đã xong: %d | Chủ đề yếu: %s | Từ hay sai: %s | Bài thi gần nhất: %s",
                childName,
                request.currentStreak() != null ? request.currentStreak() : 0,
                request.weeklyStudyMinutes() != null ? request.weeklyStudyMinutes() : 0L,
                request.completedSessionsCount() != null ? request.completedSessionsCount() : 0L,
                weakTopicsStr,
                weakWordsStr,
                examStr
        );

        String reply = chatService.generateResponse(userPrompt, systemPrompt);
        return ResponseEntity.ok(ApiResponse.success(ChatResponse.builder().reply(reply).build()));
    }
}