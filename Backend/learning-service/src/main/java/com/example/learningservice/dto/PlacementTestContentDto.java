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
public class PlacementTestContentDto {
    private String testId;
    private String title;
    private List<ListeningQuestion> listeningQuestions;
    private List<MatchingQuestion> matchingQuestions;
    private List<MatchingMeaning> matchingMeanings;
    private List<GrammarQuestion> grammarQuestions;

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class ListeningQuestion {
        private String questionId;
        private String topic;
        private String audioUrl;
        private List<ListeningOption> options;
    }

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class ListeningOption {
        private String id;
        private String imageUrl;
    }

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class MatchingQuestion {
        private String questionId;
        private String topic;
        private String word;
    }

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class MatchingMeaning {
        private String id;
        private String meaning;
    }

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class GrammarQuestion {
        private String questionId;
        private String topic;
        private String partTitle;
        private String grammarName;
        private String type;
        private String prompt;
        private String imageUrl;
        private List<String> options;
        private List<String> words;
    }
}
