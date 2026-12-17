package com.example.learningservice.controllers;

import com.example.learningservice.dto.DecliningStudentResponse;
import com.example.learningservice.dto.ExamDetailResponse;
import com.example.learningservice.dto.ExamHistoryDetailResponse;
import com.example.learningservice.dto.ExamHistoryItemResponse;
import com.example.learningservice.dto.ExamResultResponse;
import com.example.learningservice.dto.ExamSubmitRequest;
import com.example.learningservice.dto.ExamSummaryResponse;
import com.example.learningservice.services.ExamService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/exams")
@RequiredArgsConstructor
public class ExamController {

    private final ExamService examService;

    /**
     * Lấy danh sách tất cả đề thi (không bao gồm payload câu hỏi).
     * GET /api/exams
     */
    @GetMapping
    public ResponseEntity<List<ExamSummaryResponse>> getAllExams(@RequestParam(required = false) Long userId) {
        return ResponseEntity.ok(examService.getAllExams(userId));
    }

    /**
     * Lấy chi tiết một đề thi theo ID, bao gồm toàn bộ câu hỏi.
     * GET /api/exams/{examId}
     */
    @GetMapping("/{examId}")
    public ResponseEntity<ExamDetailResponse> getExamById(@PathVariable Long examId) {
        return ResponseEntity.ok(examService.getExamById(examId));
    }

    /**
     * Nộp bài thi, tính điểm và lưu lịch sử.
     * POST /api/exams/{examId}/submit?userId={userId}
     */
    @PostMapping("/{examId}/submit")
    public ResponseEntity<ExamResultResponse> submitExam(
            @PathVariable Long examId,
            @RequestParam Long userId,
            @RequestBody ExamSubmitRequest request) {
        return ResponseEntity.ok(examService.submitExam(userId, examId, request));
    }

    /**
     * Lấy lịch sử làm bài của một user.
     * GET /api/exams/history?userId={userId}
     */
    @GetMapping("/history")
    public ResponseEntity<List<ExamHistoryItemResponse>> getExamHistory(@RequestParam Long userId) {
        return ResponseEntity.ok(examService.getExamHistory(userId));
    }

    /**
     * Lấy chi tiết một lần làm bài (gồm đáp án user + đề thi để so sánh).
     * GET /api/exams/history/{historyId}
     */
    @GetMapping("/history/{historyId}")
    public ResponseEntity<ExamHistoryDetailResponse> getHistoryDetail(@PathVariable Long historyId) {
        return ResponseEntity.ok(examService.getHistoryDetail(historyId));
    }

    /**
     * Lấy danh sách học sinh có điểm thi giảm liên tục >= 3 lần (dành cho admin).
     * GET /api/exams/declining-students
     */
    @GetMapping("/declining-students")
    public ResponseEntity<List<DecliningStudentResponse>> getDecliningStudents() {
        return ResponseEntity.ok(examService.getDecliningStudents());
    }
}
