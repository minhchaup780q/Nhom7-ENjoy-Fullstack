package com.example.learningservice.dto;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CompleteWordRequest {
    private Long userId;
    private String word;
    private String topic;
    /** Optional: "READING" | "LISTENING" để đánh dấu hoàn thành riêng từng vòng */
    private String round;
}
