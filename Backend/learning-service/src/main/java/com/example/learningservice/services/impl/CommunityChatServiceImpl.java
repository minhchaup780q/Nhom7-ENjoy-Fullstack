package com.example.learningservice.services.impl;

import com.example.learningservice.dto.CommunityChatMessageDto;
import com.example.learningservice.dto.CommunityChatPageResponseDto;
import com.example.learningservice.entities.CommunityChatMessage;
import com.example.learningservice.entities.CommunityChatReport;
import com.example.learningservice.repositories.CommunityChatReportRepository;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;
import com.example.learningservice.repositories.CommunityChatMessageRepository;
import com.example.learningservice.services.CommunityChatService;
import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.data.redis.core.StringRedisTemplate;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Slf4j
@Service
@RequiredArgsConstructor
public class CommunityChatServiceImpl implements CommunityChatService {

    private static final ZoneId ZONE_VN = ZoneId.of("Asia/Ho_Chi_Minh");

    private final CommunityChatMessageRepository communityChatMessageRepository;
    private final CommunityChatReportRepository reportRepository;
    private final StringRedisTemplate redis;
    private final ObjectMapper objectMapper;

    // Socket phát tin trước khi worker RabbitMQ ghi DB. Chỉ dùng nội dung từ Redis của server.
    private Optional<CommunityChatMessage> recoverMessage(String key) {
        var entries = redis.opsForList().range("chat:community:recent_messages", -50, -1);
        if (entries == null) return Optional.empty();
        for (String entry : entries) {
            try {
                var dto = objectMapper.readValue(entry, CommunityChatMessageDto.class);
                if (dto == null || dto.getId() == null) continue;
                String cachedKey = dto.getPublicId() != null ? dto.getPublicId() : "legacy-" + dto.getId();
                if (key.equals(cachedKey)) return Optional.ofNullable(saveMessage(dto));
            } catch (JsonProcessingException e) {
                log.warn("Bỏ qua tin nhắn Redis không hợp lệ");
            }
        }
        return Optional.empty();
    }

    @Override
    @Transactional
    public void reportMessage(String messageKey, Long reporterId, String reason) {
        if (reporterId == null || reporterId <= 0) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Vui lòng đăng nhập.");
        }
        if (reason == null || reason.isBlank() || reason.length() > 200) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Lý do báo cáo cần từ 1 đến 200 ký tự.");
        }
        // Socket cũ dùng thời gian mili giây. Bản ghi đã khôi phục vẫn tra được sau khi Redis hết hạn.
        String key = messageKey.matches("[0-9]{13}") ? "legacy-" + messageKey : messageKey;
        var result = key.matches("[0-9]{1,18}")
                ? communityChatMessageRepository.findById(Long.parseLong(key))
                : communityChatMessageRepository.findByPublicId(key).or(() -> recoverMessage(key));
        var message = result.filter(m -> !Boolean.TRUE.equals(m.getIsDelete()))
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.GONE,
                        "Tin nhắn không còn trong lịch sử trò chuyện."));
        if (reporterId.equals(message.getUserId())) {
            throw new ResponseStatusException(HttpStatus.FORBIDDEN, "Không thể báo cáo tin nhắn của mình.");
        }
        if (!reportRepository.existsByMessageIdAndReporterId(message.getId(), reporterId)) {
            reportRepository.save(new CommunityChatReport(message, reporterId, reason.strip(), nowVn()));
        }
    }

    private LocalDateTime nowVn() {
        return LocalDateTime.now(ZONE_VN);
    }

    @Override
    @Transactional(readOnly = true)
    public CommunityChatPageResponseDto getRecentMessages(Long beforeId, int limit) {
        int pageSize = limit > 0 ? Math.min(limit, 50) : 30; // Mặc định 30 tin nhắn, tối đa 50 tin

        List<CommunityChatMessage> rawMessages;
        if (beforeId == null || beforeId <= 0) {
            // Lấy 30 tin nhắn mới nhất
            rawMessages = communityChatMessageRepository.findTop30ByIsDeleteFalseOrderByIdDesc();
        } else {
            // Lấy 30 tin nhắn cũ hơn beforeId
            rawMessages = communityChatMessageRepository.findByIdLessThanAndIsDeleteFalseOrderByIdDesc(
                    beforeId, PageRequest.of(0, pageSize)
            );
        }

        if (rawMessages == null || rawMessages.isEmpty()) {
            return CommunityChatPageResponseDto.builder()
                    .messages(Collections.emptyList())
                    .hasMore(false)
                    .oldestId(null)
                    .totalReturned(0)
                    .build();
        }

        // Tìm tin nhắn cũ nhất trong lô này để phục vụ lượt kéo trang tiếp theo
        Long oldestId = rawMessages.get(rawMessages.size() - 1).getId();
        boolean hasMore = communityChatMessageRepository.existsByIdLessThanAndIsDeleteFalse(oldestId);

        // Đảo ngược danh sách để trả về thứ tự thời gian tăng dần (cũ ở trên, mới ở dưới)
        List<CommunityChatMessage> chronologicalMessages = new ArrayList<>(rawMessages);
        Collections.reverse(chronologicalMessages);

        List<CommunityChatMessageDto> dtos = chronologicalMessages.stream()
                .map(msg -> CommunityChatMessageDto.builder()
                        .id(msg.getId())
                        .publicId(msg.getPublicId())
                        .userId(msg.getUserId())
                        .username(msg.getUsername())
                        .avatarUrl(msg.getAvatarUrl())
                        .content(msg.getContent())
                        .messageType(msg.getMessageType())
                        .createdAt(msg.getCreateAt())
                        .build())
                .collect(Collectors.toList());

        return CommunityChatPageResponseDto.builder()
                .messages(dtos)
                .hasMore(hasMore)
                .oldestId(oldestId)
                .totalReturned(dtos.size())
                .build();
    }

    @Override
    @Transactional
    public CommunityChatMessage saveMessage(CommunityChatMessageDto dto) {
        if (dto == null || dto.getUserId() == null || dto.getContent() == null || dto.getContent().isBlank()) {
            log.warn("Bỏ qua tin nhắn không hợp lệ: {}", dto);
            return null;
        }

        String publicId = dto.getPublicId();
        if (publicId == null && dto.getId() != null) publicId = "legacy-" + dto.getId();
        if (publicId != null) {
            var existing = communityChatMessageRepository.findByPublicId(publicId);
            if (existing.isPresent()) return existing.get();
        }
        LocalDateTime timestamp = dto.getCreatedAt() != null ? dto.getCreatedAt() : nowVn();

        CommunityChatMessage entity = CommunityChatMessage.builder()
                .publicId(publicId)
                .userId(dto.getUserId())
                .username(dto.getUsername() != null && !dto.getUsername().isBlank() ? dto.getUsername() : "Người dùng #" + dto.getUserId())
                .avatarUrl(dto.getAvatarUrl())
                .content(dto.getContent().trim())
                .messageType(dto.getMessageType() != null ? dto.getMessageType() : "TEXT")
                .build();

        entity.setCreateAt(timestamp);
        entity.setUpdateAt(timestamp);
        entity.setIsDelete(false);

        CommunityChatMessage saved = communityChatMessageRepository.save(entity);
        log.info("[Chat Persistence] Đã lưu tin nhắn ID #{} từ User #{} ({}) vào MariaDB",
                saved.getId(), saved.getUserId(), saved.getUsername());
        return saved;
    }
}
