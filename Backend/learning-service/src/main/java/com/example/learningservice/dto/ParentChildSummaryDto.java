package com.example.learningservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ParentChildSummaryDto {
    private Long childId;
    private int currentStreak;
    private int longestStreak;
    private long totalStudySeconds;
    private long weeklyStudySeconds;
    private long completedSessionsCount;
    private long needsReviewMistakesCount;
    private long masteredMistakesCount;
    private UserExamTargetDto examTarget;
    private VocabStatsResponse vocabStats;
    private List<WeakWordItem> weakWords;

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class WeakWordItem {
        private String word;
        private String topic;
        private int wrongCount;
    }
}
