package edu.iuh.fit.chatbot_service.config;

import com.fasterxml.jackson.databind.JsonNode;
import org.springframework.ai.chat.messages.AssistantMessage;
import org.springframework.ai.chat.model.ChatModel;
import org.springframework.ai.chat.model.ChatResponse;
import org.springframework.ai.chat.model.Generation;
import org.springframework.ai.chat.prompt.Prompt;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.web.client.RestClient;
import org.springframework.web.client.RestClientException;
import org.springframework.web.client.RestClientResponseException;
import org.springframework.web.server.ResponseStatusException;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

final class GeminiChatModel implements ChatModel {
    private final RestClient client;
    private final String apiKey;
    private final String model;

    GeminiChatModel(RestClient client, String apiKey, String model) {
        this.client = client;
        this.apiKey = apiKey;
        this.model = model;
    }

    @Override
    public ChatResponse call(Prompt prompt) {
        if (apiKey.isBlank()) {
            throw new ResponseStatusException(HttpStatus.SERVICE_UNAVAILABLE,
                    "Chưa cấu hình GEMINI_API_KEY trong .env của máy chủ.");
        }

        var contents = new ArrayList<Map<String, Object>>();
        var system = new ArrayList<Map<String, String>>();
        for (var message : prompt.getInstructions()) {
            var part = Map.of("text", message.getText());
            switch (message.getMessageType()) {
                case SYSTEM -> system.add(part);
                case USER -> contents.add(Map.of("role", "user", "parts", List.of(part)));
                case ASSISTANT -> contents.add(Map.of("role", "model", "parts", List.of(part)));
                default -> throw new IllegalArgumentException("Unsupported message type");
            }
        }
        Map<String, Object> body = new HashMap<>();
        body.put("contents", contents);
        if (!system.isEmpty()) {
            body.put("systemInstruction", Map.of("parts", system));
        }

        JsonNode response;
        try {
            response = client.post().uri("/v1beta/models/{model}:generateContent", model)
                    .header("x-goog-api-key", apiKey)
                    .contentType(MediaType.APPLICATION_JSON)
                    .body(body)
                    .retrieve().body(JsonNode.class);
        } catch (RestClientResponseException e) {
            // Do not echo Google's error body, user prompts or API credentials.
            throw switch (e.getStatusCode().value()) {
                case 429 -> new ResponseStatusException(HttpStatus.TOO_MANY_REQUESTS,
                        "Đã chạm hạn mức Gemini. Kiểm tra quota trong Google AI Studio.");
                case 400, 401, 403, 404 -> new ResponseStatusException(HttpStatus.BAD_GATEWAY,
                        "Gemini từ chối yêu cầu. Kiểm tra API key, model và nội dung gửi đi.");
                default -> unavailable();
            };
        } catch (RestClientException e) {
            throw unavailable();
        }

        if (response == null) throw unavailable();
        var text = new StringBuilder();
        var candidate = response.path("candidates").path(0);
        for (var part : candidate.path("content").path("parts")) {
            if (!part.path("thought").asBoolean() && part.path("text").isTextual()) {
                text.append(part.get("text").asText());
            }
        }
        if (text.toString().isBlank() || "MAX_TOKENS".equals(candidate.path("finishReason").asText())) {
            throw new ResponseStatusException(HttpStatus.BAD_GATEWAY, "Gemini không trả về câu trả lời đầy đủ.");
        }
        return new ChatResponse(List.of(new Generation(new AssistantMessage(text.toString().strip()))));
    }

    private static ResponseStatusException unavailable() {
        return new ResponseStatusException(HttpStatus.BAD_GATEWAY, "Không kết nối được với Gemini.");
    }
}
