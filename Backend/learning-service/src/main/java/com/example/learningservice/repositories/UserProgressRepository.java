package com.example.learningservice.repositories;

import com.example.learningservice.entities.UserProgress;
import com.example.learningservice.entities.enums.SessionStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public interface UserProgressRepository extends JpaRepository<UserProgress, Long> {
    // Một ngày chỉ tính một lần, kể cả khi vừa hoàn thành bài vừa nhận XP.
    @Query(value = """
            SELECT DATE(completed_at) AS study_day FROM user_progress
            WHERE user_id = :userId AND status = 'FINISH' AND is_delete = 0 AND completed_at IS NOT NULL
            UNION
            SELECT DATE(create_at) AS study_day FROM xp_transactions
            WHERE user_id = :userId AND xp_amount > 0 AND is_delete = 0 AND create_at IS NOT NULL
            """, nativeQuery = true)
    List<LocalDate> findStudyDates(@Param("userId") Long userId);

    List<UserProgress> findByUserId(Long userId);
    Optional<UserProgress> findByUserIdAndSessionId(Long userId, Long sessionId);
    List<UserProgress> findByUserIdAndStatus(Long userId, SessionStatus status);
    List<UserProgress> findByUserIdAndStatusAndCompletedAtBetween(Long userId, SessionStatus status, LocalDateTime start, LocalDateTime end);
    List<UserProgress> findByUserIdAndStatusOrderByCompletedAtDesc(Long userId, SessionStatus status);

    // Phục vụ kiểm tra tiến độ học sinh khi Admin xóa hoặc thao tác bài học
    boolean existsBySessionId(Long sessionId);
    long countBySessionId(Long sessionId);
    List<UserProgress> findBySessionIdAndStatus(Long sessionId, SessionStatus status);
}
