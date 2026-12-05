package com.example.learningservice.dto;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class SavePracticeCacheRequest {
    private Long userId;
    private String roundType;
    private String topic;
    private String wordsKey;
    private String payloadJson;
}
