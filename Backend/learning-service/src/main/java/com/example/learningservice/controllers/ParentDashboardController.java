package com.example.learningservice.controllers;

import com.example.learningservice.dto.LeaderboardResponseDto;
import com.example.learningservice.dto.MistakeStatsResponse;
import com.example.learningservice.dto.ParentChildSummaryDto;
import com.example.learningservice.dto.UserExamTargetDto;
import com.example.learningservice.dto.VocabStatsResponse;
import com.example.learningservice.entities.UserProgress;
import com.example.learningservice.entities.UserVocabularyTracking;
import com.example.learningservice.entities.enums.SessionStatus;
import com.example.learningservice.entities.enums.VocabTrackingStatus;
import com.example.learningservice.repositories.UserProgressRepository;
import com.example.learningservice.repositories.UserVocabularyTrackingRepository;
import com.example.learningservice.services.LeaderboardService;
import com.example.learningservice.services.MistakeService;
import com.example.learningservice.services.ParentAccessService;
import com.example.learningservice.services.UserExamTargetService;
import com.example.learningservice.services.VocabularyTrackingService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping({"/api/parent/dashboard", "/api/progress/parent"})
@RequiredArgsConstructor
public class ParentDashboardController {

    private final ParentAccessService parentAccessService;
    private final LeaderboardService leaderboardService;
    private final UserProgressRepository userProgressRepository;
    private final MistakeService mistakeService;
    private final UserVocabularyTrackingRepository vocabTrackingRepository;
    private final UserExamTargetService userExamTargetService;
    private final VocabularyTrackingService vocabularyTrackingService;

    @GetMapping("/child-summary")
    public ResponseEntity<ParentChildSummaryDto> getChildSummary(
            @RequestHeader(value = "X-User-Id", required = false) Long requesterId,
            @RequestParam("childId") Long childId) {
        parentAccessService.verifyAccess(requesterId, childId);

        LeaderboardResponseDto.StreakDto streak = null;
        try {
            streak = leaderboardService.getUserStreak(childId);
        } catch (Exception ignored) {
        }

        List<UserProgress> progresses = userProgressRepository.findByUserId(childId);
        LocalDateTime sevenDaysAgo = LocalDateTime.now().minusDays(7);

        long totalStudySeconds = 0;
        long weeklyStudySeconds = 0;
        long completedSessionsCount = 0;
        for (UserProgress p : progresses) {
            if (p.getStatus() == SessionStatus.FINISH) {
                completedSessionsCount++;
            }
            int sec = p.getDurationSeconds() != null ? p.getDurationSeconds() : 0;
            totalStudySeconds += sec;
            if (p.getCompletedAt() != null && !p.getCompletedAt().isBefore(sevenDaysAgo)) {
                weeklyStudySeconds += sec;
            }
        }

        MistakeStatsResponse mistakeStats = null;
        try {
            mistakeStats = mistakeService.getUserMistakeStats(childId);
        } catch (Exception ignored) {
        }

        List<UserVocabularyTracking> weakList = vocabTrackingRepository
                .findByUserIdAndStatus(childId, VocabTrackingStatus.WEAK);
        List<ParentChildSummaryDto.WeakWordItem> weakWords = weakList != null
                ? weakList.stream()
                    .limit(12)
                    .map(w -> ParentChildSummaryDto.WeakWordItem.builder()
                            .word(w.getWord())
                            .topic(w.getTopic())
                            .wrongCount(1)
                            .build())
                    .collect(Collectors.toList())
                : Collections.emptyList();

        UserExamTargetDto examTarget = null;
        try {
            examTarget = userExamTargetService.getUserTarget(childId);
        } catch (Exception ignored) {
        }

        VocabStatsResponse vocabStats = null;
        try {
            vocabStats = vocabularyTrackingService.getVocabStats(childId);
        } catch (Exception ignored) {
        }

        return ResponseEntity.ok(ParentChildSummaryDto.builder()
                .childId(childId)
                .currentStreak(streak != null ? streak.getCurrentStreak() : 0)
                .longestStreak(streak != null ? streak.getLongestStreak() : 0)
                .totalStudySeconds(totalStudySeconds)
                .weeklyStudySeconds(weeklyStudySeconds)
                .completedSessionsCount(completedSessionsCount)
                .needsReviewMistakesCount(mistakeStats != null ? mistakeStats.getNeedsReviewCount() : 0)
                .masteredMistakesCount(mistakeStats != null ? mistakeStats.getMasteredCount() : 0)
                .examTarget(examTarget)
                .vocabStats(vocabStats)
                .weakWords(weakWords)
                .build());
    }
}
