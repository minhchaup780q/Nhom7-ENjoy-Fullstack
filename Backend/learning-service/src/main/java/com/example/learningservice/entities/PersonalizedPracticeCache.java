package com.example.learningservice.entities;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

/**
 * Lưu cache bài tập Vòng Đọc / Vòng Nghe đã được AI sinh ra cho user,
 * giúp khôi phục lại bài cũ khi thoát giữa chừng (tránh tốn token gọi AI lại).
 */
@Entity
@Table(
    name = "personalized_practice_cache",
    uniqueConstraints = @UniqueConstraint(columnNames = {"user_id", "round_type", "words_key"})
)
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PersonalizedPracticeCache {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Column(name = "round_type", nullable = false, length = 20)
    private String roundType;

    @Column(name = "topic", length = 150)
    private String topic;

    @Column(name = "words_key", nullable = false, length = 500)
    private String wordsKey;

    @Column(name = "payload_json", nullable = false, columnDefinition = "LONGTEXT")
    private String payloadJson;

    @Column(name = "created_at")
    private LocalDateTime createdAt;

    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
}
