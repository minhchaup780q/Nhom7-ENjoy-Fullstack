package com.example.learningservice.services.impl;

import com.example.learningservice.entities.Part;
import com.example.learningservice.entities.Session;
import com.example.learningservice.entities.Topic;
import com.example.learningservice.entities.UserProgress;
import com.example.learningservice.entities.enums.SessionStatus;
import com.example.learningservice.entities.enums.SessionType;
import com.example.learningservice.repositories.LevelRepository;
import com.example.learningservice.repositories.PartRepository;
import com.example.learningservice.repositories.SessionRepository;
import com.example.learningservice.repositories.TopicRepository;
import com.example.learningservice.repositories.UserProgressRepository;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class TopicServiceImplTest {

    private static final Long USER_ID = 101L;
    private static final Long TOPIC_ID = 1L;
    private static final Long PART_ID = 2L;
    private static final Long SESSION_ID = 3L;

    @Mock
    private TopicRepository topicRepository;

    @Mock
    private LevelRepository levelRepository;

    @Mock
    private PartRepository partRepository;

    @Mock
    private SessionRepository sessionRepository;

    @Mock
    private UserProgressRepository userProgressRepository;

    @Mock
    private ObjectMapper objectMapper;

    @InjectMocks
    private TopicServiceImpl topicService;

    @Test
    void getTopicsWithProgress_keepsHiddenTopicsAsCompletedForRoadmap() {
        Topic topic = Topic.builder().id(TOPIC_ID).title("Food").build();
        Part part = Part.builder().id(PART_ID).build();
        Session session = Session.builder()
                .id(SESSION_ID)
                .orderIndex(1)
                .sessionType(SessionType.FLASHCARD)
                .build();
        UserProgress skippedProgress = UserProgress.builder()
                .userId(USER_ID)
                .session(session)
                .status(SessionStatus.SKIPPED)
                .build();

        when(topicRepository.findByLevelIdAndIsDeleteFalseAndIsPublishedTrueOrderByOrderIndexAsc(1L))
                .thenReturn(List.of(topic));
        when(userProgressRepository.findByUserId(USER_ID)).thenReturn(List.of(skippedProgress));
        when(partRepository.findByTopicIdAndIsDeleteFalseAndIsPublishedTrueOrderByOrderIndexAsc(TOPIC_ID))
                .thenReturn(List.of(part));
        when(sessionRepository.findByPartIdAndIsDeleteFalseAndIsPublishedTrueOrderByOrderIndexAsc(PART_ID))
                .thenReturn(List.of(session));

        var result = topicService.getTopicsWithProgress(1L, USER_ID);

        assertThat(result).hasSize(1);
        assertThat(result.get(0).getLearningStatus()).isEqualTo("HIDDEN");
        assertThat(result.get(0).getTotalActiveSessions()).isZero();
        assertThat(result.get(0).getProgressPercent()).isEqualTo(100);
    }
}
