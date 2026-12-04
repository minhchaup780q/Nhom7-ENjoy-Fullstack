package com.example.learningservice.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class PlacementExamResourceDto {
    private String testId;
    private String title;
    private List<VocabularyEntry> vocabulary;
    private List<GrammarEntry> grammar;

    @Data
    @NoArgsConstructor
    @AllArgsConstructor
    public static class VocabularyEntry {
        private String questionId;
        private String topic;
        private String partTitle;
        private String word;
        private String translation;
        private String audioUrl;
        private String imageUrl;
        private List<String> distractorImageUrls;
        private String questionType;
    }

    @Data
    @NoArgsConstructor
    @AllArgsConstructor
    public static class GrammarEntry {
        private String questionId;
        private String topic;
        private String partTitle;
        private String grammarName;
        private String type;
        private String prompt;
        private String imageUrl;
        private String answer;
        private List<String> options;
    }
}
