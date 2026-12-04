package edu.iuh.fit.chatbot_service.dto;

import java.util.List;

public record ParentInsightRequest(
        String childName,
        Integer currentStreak,
        Long weeklyStudyMinutes,
        Long completedSessionsCount,
        List<String> weakTopics,
        List<String> weakWords,
        String latestExamSummary
) {
}
