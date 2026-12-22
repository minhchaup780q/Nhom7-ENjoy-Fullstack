package edu.iuh.fit.chatbot_service.config;

import edu.iuh.fit.chatbot_service.service.ChatService;
import edu.iuh.fit.chatbot_service.service.GrammarChallengeService;
import edu.iuh.fit.chatbot_service.service.GrammarRAGService;
import org.junit.jupiter.api.Test;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.test.web.client.MockRestServiceServer;
import org.springframework.web.client.RestClient;
import org.springframework.web.server.ResponseStatusException;

import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.springframework.test.web.client.match.MockRestRequestMatchers.*;
import static org.springframework.test.web.client.response.MockRestResponseCreators.*;

class GeminiChatModelTest {
    private final RestClient.Builder builder = RestClient.builder().baseUrl("https://generativelanguage.googleapis.com");
    private final MockRestServiceServer google = MockRestServiceServer.bindTo(builder).build();

    private ChatClient client(String key) {
        return ChatClient.builder(new GeminiChatModel(builder.build(), key, "gemini-3.5-flash-lite")).build();
    }

    @Test
    void passesSystemContextAndReturnsOnlyVisibleText() {
        google.expect(requestTo("https://generativelanguage.googleapis.com/v1beta/models/gemini-3.5-flash-lite:generateContent"))
                .andExpect(header("x-goog-api-key", "test-key"))
                .andExpect(jsonPath("$.contents[0].parts[0].text").value("Hello"))
                .andExpect(jsonPath("$.systemInstruction.parts[0].text").value("Ngữ cảnh bài học/yêu cầu:\nNumbers"))
                .andExpect(jsonPath("$.generationConfig.maxOutputTokens").doesNotExist())
                .andRespond(withSuccess("""
                        {"candidates":[{"content":{"parts":[{"thought":true,"text":"hidden"},{"text":"Hel"},{"text":"lo"}]}}]}
                        """, MediaType.APPLICATION_JSON));
        assertThat(new ChatService(client("test-key")).generateResponse("Hello", "Numbers")).isEqualTo("Hello");
        google.verify();
    }

    @Test
    void missingKeyMakesNoRequestAndLocalGrammarStillWorks() {
        var grammar = new GrammarRAGService(Optional.empty());
        grammar.init();
        assertThat(grammar.getRandomGrammarForListening(null, "animals", 3).lines().count()).isEqualTo(3);
        var service = new GrammarChallengeService(client(""), grammar);
        var error = assertThrows(ResponseStatusException.class,
                () -> service.generateGrammarChallenge("cat", "animals", null));
        assertThat(error.getStatusCode()).isEqualTo(HttpStatus.SERVICE_UNAVAILABLE);
        google.verify();
    }

    @Test
    void reportsQuotaWithoutRetryOrUpstreamErrorBody() {
        google.expect(anything()).andRespond(withStatus(HttpStatus.TOO_MANY_REQUESTS).body("sensitive data"));
        var error = assertThrows(ResponseStatusException.class,
                () -> new ChatService(client("test-key")).generateResponse("Hello", null));
        assertThat(error.getStatusCode()).isEqualTo(HttpStatus.TOO_MANY_REQUESTS);
        assertThat(error.getMessage()).doesNotContain("sensitive data", "test-key");
        google.verify();
    }
}
