package edu.vn.iuh.fit.authservice.dto.request;

import lombok.Data;

@Data
public class WeeklyParentReportRequest {
    private String recipientEmail;
    private String parentName;
    private String childName;
    private Integer currentStreak;
    private Long weeklyMinutes;
    private Long completedSessions;
    private String weakTopics;
    private String latestExamSummary;
    private String aiAdvice;
}
