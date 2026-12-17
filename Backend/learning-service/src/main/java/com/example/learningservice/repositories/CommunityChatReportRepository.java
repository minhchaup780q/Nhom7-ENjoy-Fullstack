package com.example.learningservice.repositories;

import com.example.learningservice.entities.CommunityChatReport;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CommunityChatReportRepository extends JpaRepository<CommunityChatReport, Long> {
    boolean existsByMessageIdAndReporterId(Long messageId, Long reporterId);
}
