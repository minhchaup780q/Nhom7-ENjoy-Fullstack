package com.example.learningservice.dto;

import com.fasterxml.jackson.annotation.JsonRawValue;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ExamHistoryDetailResponse {
    private Long id;
    private Long examId;
    private String examTitle;
    private String examType;
    private Integer totalCorrect;
    private Integer totalQuestions;
    private Integer listeningShields;
    private Integer readingShields;

    @JsonRawValue
    private String partScores;

    private LocalDateTime completedAt;

    @JsonRawValue
    private String answersPayload;

    @JsonRawValue
    private String listeningPayload;

    @JsonRawValue
    private String readingPayload;
}
