package com.example.learningservice.entities;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;

@Entity
@Getter
@NoArgsConstructor
@Table(name = "community_chat_reports", uniqueConstraints =
        @UniqueConstraint(columnNames = {"message_id", "reporter_id"}))
public class CommunityChatReport {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "message_id", nullable = false)
    private CommunityChatMessage message;

    @Column(name = "reporter_id", nullable = false)
    private Long reporterId;

    @Column(nullable = false, length = 200)
    private String reason;

    @Column(nullable = false, length = 20)
    private String status = "PENDING";

    @Column(name = "created_at", nullable = false)
    private LocalDateTime createdAt;

    public CommunityChatReport(CommunityChatMessage message, Long reporterId, String reason, LocalDateTime createdAt) {
        this.message = message;
        this.reporterId = reporterId;
        this.reason = reason;
        this.createdAt = createdAt;
    }
}
