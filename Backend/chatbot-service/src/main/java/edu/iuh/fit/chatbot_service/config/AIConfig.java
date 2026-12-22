package edu.iuh.fit.chatbot_service.config;

import org.springframework.ai.chat.client.ChatClient;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.client.JdkClientHttpRequestFactory;
import org.springframework.web.client.RestClient;

import java.net.http.HttpClient;
import java.time.Duration;

@Configuration
public class AIConfig {

    @Bean
    public ChatClient chatClient(RestClient.Builder builder,
                                 @Value("${gemini.api-key}") String key,
                                 @Value("${gemini.model}") String model) {
        var http = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(10)).build();
        var factory = new JdkClientHttpRequestFactory(http);
        factory.setReadTimeout(Duration.ofSeconds(90));
        RestClient client = builder.baseUrl("https://generativelanguage.googleapis.com")
                .requestFactory(factory).build();
        return ChatClient.builder(new GeminiChatModel(client, key.strip(), model.strip())).build();
    }

    // Previous Spring AI Ollama starter:
    // @Bean
    // public ChatClient chatClient(ChatClient.Builder builder) {
    //     return builder.build();
    // }
}
