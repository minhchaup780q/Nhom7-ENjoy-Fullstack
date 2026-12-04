package com.example.learningservice.dto;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class MistakeStatsResponse {
    private long totalMistakes;
    private long needsReviewCount;
    private long reviewedCount;
    private long masteredCount;
    private long dueTodayCount;
    private long waiting1DayCount;
    private long waiting3DaysCount;
    private long waiting7DaysCount;
}
