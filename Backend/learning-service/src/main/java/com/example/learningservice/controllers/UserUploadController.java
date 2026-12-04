package com.example.learningservice.controllers;

import com.example.learningservice.services.S3UploadService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping({"/api/uploads", "/api/progress/uploads"})
@RequiredArgsConstructor
public class UserUploadController {

    private final S3UploadService s3UploadService;

    private static final List<String> IMAGE_TYPES = List.of(
            "image/jpeg", "image/png", "image/webp", "image/jpg", "image/gif"
    );

    @PostMapping("/avatar")
    public ResponseEntity<Map<String, String>> uploadAvatar(@RequestParam("file") MultipartFile file) {
        validateImage(file, 5 * 1024 * 1024);
        String url = s3UploadService.uploadFile(file, "user-avatars");
        return ResponseEntity.ok(Map.of("url", url));
    }

    @PostMapping("/background")
    public ResponseEntity<Map<String, String>> uploadBackground(@RequestParam("file") MultipartFile file) {
        validateImage(file, 10 * 1024 * 1024);
        String url = s3UploadService.uploadFile(file, "user-backgrounds");
        return ResponseEntity.ok(Map.of("url", url));
    }

    private void validateImage(MultipartFile file, long maxBytes) {
        if (file == null || file.isEmpty()) {
            throw new IllegalArgumentException("Vui lòng chọn file ảnh.");
        }
        String type = file.getContentType();
        if (type == null || !IMAGE_TYPES.contains(type.toLowerCase())) {
            throw new IllegalArgumentException("Chỉ chấp nhận ảnh JPG, PNG, WEBP hoặc GIF.");
        }
        if (file.getSize() > maxBytes) {
            throw new IllegalArgumentException("Dung lượng ảnh vượt quá giới hạn cho phép.");
        }
    }
}
