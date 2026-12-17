package com.example.learningservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DecliningStudentResponse {
    private Long userId;
    private String username;
    private String avatarUrl;
    private List<ScoreSnapshot> recentScores;
    private int consecutiveDrops;

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class ScoreSnapshot {
        private int totalCorrect;
        private int totalQuestions;
        private String examTitle;
        private LocalDateTime completedAt;
    }
}
