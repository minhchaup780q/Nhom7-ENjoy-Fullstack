package com.example.learningservice.repositories;

import com.example.learningservice.entities.NotebookEntry;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.Optional;

public interface NotebookRepository extends JpaRepository<NotebookEntry, Long> {
    List<NotebookEntry> findByUserIdOrderByIdDesc(Long userId);
    long countByUserIdAndNeedsReviewTrue(Long userId);
    Optional<NotebookEntry> findByUserIdAndWordKey(Long userId, String wordKey);
    long deleteByUserIdAndId(Long userId, Long id);
}
