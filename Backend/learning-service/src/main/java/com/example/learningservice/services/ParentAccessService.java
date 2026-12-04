package com.example.learningservice.services;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.server.ResponseStatusException;

import java.util.Map;

@Service
@Slf4j
public class ParentAccessService {

    private final RestTemplate restTemplate = new RestTemplate();

    @Value("${app.user-service.url:http://localhost:8083}")
    private String userServiceUrl;

    /**
     * Xác thực quyền truy cập dữ liệu của targetUserId.
     * - Cho phép nếu requesterId == null (local/internal call) hoặc requesterId == targetUserId.
     * - Nếu khác nhau, kiểm tra liên kết LINKED giữa phụ huynh (requesterId) và học sinh (targetUserId) ở user-service.
     */
    public void verifyAccess(Long requesterId, Long targetUserId) {
        if (requesterId == null || targetUserId == null || requesterId.equals(targetUserId)) {
            return;
        }
        if (!isParentLinked(requesterId, targetUserId)) {
            throw new ResponseStatusException(
                    HttpStatus.FORBIDDEN,
                    "Bạn không có quyền truy cập dữ liệu học tập của học viên này."
            );
        }
    }

    @SuppressWarnings("unchecked")
    public boolean isParentLinked(Long parentId, Long studentId) {
        try {
            String url = String.format(
                    "%s/api/user/family/verify-link?parentId=%d&studentId=%d",
                    userServiceUrl, parentId, studentId
            );
            Map<String, Object> response = restTemplate.getForObject(url, Map.class);
            if (response != null && response.get("linked") instanceof Boolean linked) {
                return linked;
            }
        } catch (Exception e) {
            log.warn("Không thể xác thực liên kết phụ huynh-học sinh (parentId={}, studentId={}): {}",
                    parentId, studentId, e.getMessage());
        }
        return false;
    }
}
