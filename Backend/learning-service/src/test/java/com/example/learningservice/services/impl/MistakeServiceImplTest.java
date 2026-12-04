package com.example.learningservice.services.impl;

import com.example.learningservice.dto.MistakeResponse;
import com.example.learningservice.dto.MistakeStatsResponse;
import com.example.learningservice.entities.Mistake;
import com.example.learningservice.entities.enums.MistakeStatus;
import com.example.learningservice.repositories.MistakeRepository;
import com.example.learningservice.repositories.PartVocabularyRepository;
import com.example.learningservice.repositories.PersonalizedAiChallengeRepository;
import com.example.learningservice.repositories.SessionRepository;
import com.example.learningservice.repositories.VocabularyRepository;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.lenient;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class MistakeServiceImplTest {

    private static final Long USER_ID = 10L;
    private static final Long MISTAKE_ID = 20L;

    @Mock
    private MistakeRepository mistakeRepository;

    @Mock
    private VocabularyRepository vocabularyRepository;

    @Mock
    private PartVocabularyRepository partVocabularyRepository;

    @Mock
    private SessionRepository sessionRepository;

    @Mock
    private PersonalizedAiChallengeRepository personalizedAiChallengeRepository;

    @Mock
    private ObjectMapper objectMapper;

    @InjectMocks
    private MistakeServiceImpl mistakeService;

    @BeforeEach
    void setUp() {
        lenient().when(mistakeRepository.save(any(Mistake.class)))
                .thenAnswer(invocation -> invocation.getArgument(0));
    }

    @Test
    void correctAtStreakZeroSchedulesOneDayLater() {
        Mistake mistake = mistake(0, MistakeStatus.NEEDS_REVIEW, null, null);

        MistakeResponse response = submit(mistake, true);

        assertThat(response.getStatus()).isEqualTo(MistakeStatus.REVIEWED);
        assertThat(response.getCorrectStreakDays()).isEqualTo(1);
        assertThat(response.getMasteryScore()).isEqualTo(0.25);
        assertNextReview(response.getNextReviewAt(), 1);
    }

    @Test
    void correctAtStreakOneSchedulesThreeDaysLater() {
        Mistake mistake = mistake(1, MistakeStatus.REVIEWED, LocalDateTime.now().minusDays(1), LocalDateTime.now().minusSeconds(1));

        MistakeResponse response = submit(mistake, true);

        assertThat(response.getStatus()).isEqualTo(MistakeStatus.REVIEWED);
        assertThat(response.getCorrectStreakDays()).isEqualTo(2);
        assertThat(response.getMasteryScore()).isEqualTo(0.5);
        assertNextReview(response.getNextReviewAt(), 3);
    }

    @Test
    void correctAtStreakTwoSchedulesSevenDaysLaterWithoutMastering() {
        Mistake mistake = mistake(2, MistakeStatus.REVIEWED, LocalDateTime.now().minusDays(3), LocalDateTime.now().minusSeconds(1));

        MistakeResponse response = submit(mistake, true);

        assertThat(response.getStatus()).isEqualTo(MistakeStatus.REVIEWED);
        assertThat(response.getCorrectStreakDays()).isEqualTo(3);
        assertThat(response.getMasteryScore()).isEqualTo(0.75);
        assertNextReview(response.getNextReviewAt(), 7);
    }

    @Test
    void correctAtStreakThreeAfterSevenDaysMastersMistake() {
        Mistake mistake = mistake(3, MistakeStatus.REVIEWED, LocalDateTime.now().minusDays(7), LocalDateTime.now().minusSeconds(1));

        MistakeResponse response = submit(mistake, true);

        assertThat(response.getStatus()).isEqualTo(MistakeStatus.MASTERED);
        assertThat(response.getCorrectStreakDays()).isEqualTo(3);
        assertThat(response.getMasteryScore()).isEqualTo(1.0);
        assertThat(response.getNextReviewAt()).isNull();
    }

    @Test
    void incorrectAnswerResetsEveryReviewStage() {
        Mistake mistake = mistake(3, MistakeStatus.REVIEWED, LocalDateTime.now().minusDays(7), LocalDateTime.now().minusSeconds(1));

        MistakeResponse response = submit(mistake, false);

        assertThat(response.getStatus()).isEqualTo(MistakeStatus.NEEDS_REVIEW);
        assertThat(response.getCorrectStreakDays()).isZero();
        assertThat(response.getMasteryScore()).isZero();
        assertThat(response.getLastPracticedAt()).isNull();
        assertThat(response.getNextReviewAt()).isNull();
    }

    @Test
    void correctAnswerBeforeDueDateDoesNotAdvanceOrReschedule() {
        LocalDateTime dueAt = LocalDateTime.now().plusDays(2);
        Mistake mistake = mistake(2, MistakeStatus.REVIEWED, LocalDateTime.now().minusDays(1), dueAt);

        MistakeResponse response = submit(mistake, true);

        assertThat(response.getStatus()).isEqualTo(MistakeStatus.REVIEWED);
        assertThat(response.getCorrectStreakDays()).isEqualTo(2);
        assertThat(response.getNextReviewAt()).isEqualTo(dueAt);
        verify(mistakeRepository, never()).save(any(Mistake.class));
    }

    @Test
    void streakThreeWaitingForSevenDayReviewIsNotCountedAsMastered() {
        Mistake mistake = mistake(
                3,
                MistakeStatus.REVIEWED,
                LocalDateTime.now().minusDays(1),
                LocalDateTime.now().plusDays(6)
        );
        when(mistakeRepository.findByUserId(USER_ID)).thenReturn(List.of(mistake));

        MistakeStatsResponse stats = mistakeService.getUserMistakeStats(USER_ID);

        assertThat(stats.getMasteredCount()).isZero();
        assertThat(stats.getReviewedCount()).isEqualTo(1);
        assertThat(stats.getWaiting7DaysCount()).isEqualTo(1);
        assertThat(stats.getNeedsReviewCount()).isZero();
    }

    private MistakeResponse submit(Mistake mistake, boolean isCorrect) {
        when(mistakeRepository.findById(MISTAKE_ID)).thenReturn(Optional.of(mistake));
        return mistakeService.submitPracticeStep(USER_ID, MISTAKE_ID, isCorrect);
    }

    private Mistake mistake(
            int streak,
            MistakeStatus status,
            LocalDateTime lastPracticedAt,
            LocalDateTime nextReviewAt
    ) {
        return Mistake.builder()
                .id(MISTAKE_ID)
                .userId(USER_ID)
                .roundType(2)
                .status(status)
                .correctStreakDays(streak)
                .masteryScore(Math.min(streak, 3) / 4.0)
                .lastPracticedAt(lastPracticedAt)
                .nextReviewAt(nextReviewAt)
                .build();
    }

    private void assertNextReview(LocalDateTime actual, long days) {
        LocalDateTime lowerBound = LocalDateTime.now().plusDays(days).minusSeconds(1);
        LocalDateTime upperBound = LocalDateTime.now().plusDays(days).plusSeconds(1);
        assertThat(actual).isBetween(lowerBound, upperBound);
    }
}
