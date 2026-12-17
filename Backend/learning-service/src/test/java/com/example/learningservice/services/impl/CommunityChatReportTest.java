package com.example.learningservice.services.impl;

import com.example.learningservice.entities.CommunityChatMessage;
import com.example.learningservice.repositories.CommunityChatMessageRepository;
import com.example.learningservice.repositories.CommunityChatReportRepository;
import org.junit.jupiter.api.Test;
import com.example.learningservice.config.JacksonConfig;
import org.springframework.data.redis.core.StringRedisTemplate;
import java.util.List;
import org.springframework.web.server.ResponseStatusException;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

class CommunityChatReportTest {
    private final CommunityChatMessageRepository messages = mock(CommunityChatMessageRepository.class);
    private final CommunityChatReportRepository reports = mock(CommunityChatReportRepository.class);
    private final StringRedisTemplate redis = mock(StringRedisTemplate.class, RETURNS_DEEP_STUBS);
    private final CommunityChatServiceImpl service = new CommunityChatServiceImpl(messages, reports, redis,
            new JacksonConfig().objectMapper());
    private final CommunityChatMessage message = CommunityChatMessage.builder().id(4L).userId(7L).build();

    @Test
    void recoversLegacySocketTimestampFromServerCache() {
        when(redis.opsForList().range("chat:community:recent_messages", -50, -1)).thenReturn(List.of("""
            {"id":1797522312079,"userId":7,"content":"hello","createdAt":"2026-12-17T15:45:12.079Z"}
            """));
        when(messages.save(any())).thenReturn(message);
        service.reportMessage("1797522312079", 8L, "Spam");
        verify(messages).save(argThat(m -> "legacy-1797522312079".equals(m.getPublicId())
                && "hello".equals(m.getContent())));
        verify(reports).save(argThat(r -> r.getMessage() == message));
    }

    @Test
    void legacyReportSurvivesCacheEvictionAndDeletedMessagesStayDeleted() {
        when(messages.findByPublicId("legacy-1797522312079")).thenReturn(Optional.of(message));
        service.reportMessage("1797522312079", 8L, "Spam");
        verify(reports).save(any());
        message.setIsDelete(true);
        var error = assertThrows(ResponseStatusException.class,
                () -> service.reportMessage("1797522312079", 9L, "Spam"));
        assertEquals(410, error.getStatusCode().value());
        verifyNoInteractions(redis);
    }

    @Test
    void recoversBeforeWorkerAndReusesMessageOnRedelivery() {
        when(redis.opsForList().range("chat:community:recent_messages", -50, -1)).thenReturn(List.of("""
            {"id":123,"publicId":"socket-id","userId":7,"content":"hello"}
            """));
        when(messages.save(any())).thenReturn(message);
        service.reportMessage("socket-id", 8L, "Spam");
        when(messages.findByPublicId("socket-id")).thenReturn(Optional.of(message));
        var dto = com.example.learningservice.dto.CommunityChatMessageDto.builder()
                .publicId("socket-id").userId(7L).content("hello").build();
        assertSame(message, service.saveMessage(dto));
        verify(messages, times(1)).save(any());
        verify(reports).save(any());
    }

    @Test
    void resolvesLiveMessageAndSavesPendingReport() {
        when(messages.findByPublicId("live-key")).thenReturn(Optional.of(message));
        service.reportMessage("live-key", 8L, " Spam ");
        verify(reports).save(argThat(r -> r.getMessage() == message && r.getReporterId() == 8L
                && r.getReason().equals("Spam") && r.getStatus().equals("PENDING") && r.getCreatedAt() != null));
    }

    @Test
    void ignoresDuplicateOnHistoricalMessage() {
        when(messages.findById(4L)).thenReturn(Optional.of(message));
        when(reports.existsByMessageIdAndReporterId(4L, 8L)).thenReturn(true);
        service.reportMessage("4", 8L, "Spam");
        verify(reports, never()).save(any());
    }

    @Test
    void rejectsOwnMissingAndInvalidReports() {
        when(messages.findById(4L)).thenReturn(Optional.of(message));
        assertThrows(ResponseStatusException.class, () -> service.reportMessage("4", 7L, "Spam"));
        assertThrows(ResponseStatusException.class, () -> service.reportMessage("pending", 8L, "Spam"));
        assertThrows(ResponseStatusException.class, () -> service.reportMessage("4", 8L, "  "));
        assertThrows(ResponseStatusException.class, () -> service.reportMessage("4", 8L, "a".repeat(201)));
        verifyNoInteractions(reports);
    }
}
