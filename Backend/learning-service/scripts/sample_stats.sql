-- Dữ liệu minh họa cục bộ cho hai tài khoản demo. Chạy thủ công trong một transaction.
-- Không đặt vào Flyway. Không ghi đè bài thi, lỗi sai hay tiến độ học thật.
SET @today = IF(CURRENT_TIME >= '00:30:00', CURRENT_DATE, CURRENT_DATE - INTERVAL 1 DAY);
SET @v19 = (SELECT installed_on FROM flyway_schema_history WHERE version = '19' AND success = 1 LIMIT 1);
SET @allow1 = (SELECT COUNT(*) = 202 FROM user_progress WHERE user_id = 1 AND status = 'FINISH'
    AND duration_seconds = 120 AND completed_at = @v19 AND create_at = @v19 AND update_at = @v19
    AND create_by = 1 AND update_by = 1 AND is_delete = 0);
SET @allow2 = NOT EXISTS (SELECT 1 FROM user_progress WHERE user_id = 2);

-- Chỉ phân bổ lại 202 dòng mẫu V19. Ngày cuối có 4 vòng, các ngày trước 6 vòng.
UPDATE user_progress
SET completed_at = TIMESTAMP(DATE_SUB(@today, INTERVAL (33 - FLOOR((session_id-1)/6)) DAY),
        IF(session_id > 198,'00:06:00','18:30:00')) + INTERVAL (MOD(session_id-1,6)*7) MINUTE,
    duration_seconds = 60 * (2 + MOD(session_id + FLOOR((session_id-1)/6), 3) + MOD(FLOOR((session_id-1)/6)*2,3)) + MOD(session_id*13,49),
    create_at = completed_at, update_at = completed_at
WHERE @allow1 AND user_id = 1 AND session_id BETWEEN 1 AND 202 AND status = 'FINISH'
    AND duration_seconds = 120 AND completed_at = @v19 AND create_at = @v19 AND update_at = @v19
    AND create_by = 1 AND update_by = 1 AND is_delete = 0;

-- User 2 đã học đến cuối phần 9, mỗi ngày 2–4 vòng.
INSERT INTO user_progress (user_id, session_id, status, completed_at, duration_seconds, create_at, update_at, create_by, update_by, is_delete)
SELECT 2, id, 'FINISH', stamp, 60 * (3 + MOD(id, 4) + MOD(FLOOR((id-1)/4)*3,5)), stamp, stamp, 2, 2, 0
FROM (
    SELECT id, TIMESTAMP(DATE_SUB(@today, INTERVAL (19 - FLOOR((id-1)/4)) DAY),
        IF(id > 76,'00:10:00','19:15:00')) + INTERVAL (MOD(id-1,4)*11) MINUTE AS stamp
    FROM sessions WHERE id BETWEEN 1 AND 78 AND is_delete = 0
) s WHERE @allow2;

-- Điểm từng phần, mỗi phần gồm 5 câu. Đánh dấu rõ đây là lịch sử thi minh họa.
INSERT INTO exam_histories (user_id,exam_id,completed_at,create_at,update_at,is_delete,total_correct,total_questions,
    listening_shields,reading_shields,answers_payload,part_scores_payload)
SELECT uid,e.id,stamp,stamp,stamp,0,l+r,45,
    CASE WHEN l>=18 THEN 5 WHEN l>=16 THEN 4 WHEN l>=13 THEN 3 WHEN l>=11 THEN 2 ELSE 1 END,
    CASE WHEN r>=21 THEN 5 WHEN r>=19 THEN 4 WHEN r>=16 THEN 3 WHEN r>=13 THEN 2 ELSE 1 END,
    '{"sample":"demo-stats-v1","listening":{},"reading":{}}',
    JSON_OBJECT('listening', JSON_OBJECT(
        'part1Correct', FLOOR((l+2)/4), 'part1Total', 5,
        'part2Correct', FLOOR((l+3)/4), 'part2Total', 5,
        'part3Correct', FLOOR((l+0)/4), 'part3Total', 5,
        'part4Correct', FLOOR((l+1)/4), 'part4Total', 5),
        'reading', JSON_OBJECT(
        'part1Correct', FLOOR((r+2)/5), 'part1Total', 5,
        'part2Correct', FLOOR((r+3)/5), 'part2Total', 5,
        'part3Correct', FLOOR((r+4)/5), 'part3Total', 5,
        'part4Correct', FLOOR((r+0)/5), 'part4Total', 5,
        'part5Correct', FLOOR((r+1)/5), 'part5Total', 5))
FROM (
    SELECT 1 uid, 1 exam_no, 12 l, 14 r, TIMESTAMP(@today - INTERVAL 29 DAY,'19:50:00') stamp
    UNION ALL
    SELECT 1 uid, 2 exam_no, 15 l, 16 r, TIMESTAMP(@today - INTERVAL 25 DAY,'19:50:00') stamp
    UNION ALL
    SELECT 1 uid, 3 exam_no, 16 l, 20 r, TIMESTAMP(@today - INTERVAL 21 DAY,'19:50:00') stamp
    UNION ALL
    SELECT 1 uid, 1 exam_no, 13 l, 19 r, TIMESTAMP(@today - INTERVAL 17 DAY,'19:50:00') stamp
    UNION ALL
    SELECT 1 uid, 2 exam_no, 14 l, 15 r, TIMESTAMP(@today - INTERVAL 13 DAY,'19:50:00') stamp
    UNION ALL
    SELECT 1 uid, 3 exam_no, 17 l, 18 r, TIMESTAMP(@today - INTERVAL 9 DAY,'19:50:00') stamp
    UNION ALL
    SELECT 1 uid, 1 exam_no, 19 l, 22 r, TIMESTAMP(@today - INTERVAL 5 DAY,'19:50:00') stamp
    UNION ALL
    SELECT 1 uid, 2 exam_no, 18 l, 23 r, TIMESTAMP(@today - INTERVAL 1 DAY,'19:50:00') stamp
    UNION ALL
    SELECT 2 uid, 1 exam_no, 8 l, 11 r, TIMESTAMP(@today - INTERVAL 15 DAY,'20:15:00') stamp
    UNION ALL
    SELECT 2 uid, 2 exam_no, 10 l, 15 r, TIMESTAMP(@today - INTERVAL 13 DAY,'20:15:00') stamp
    UNION ALL
    SELECT 2 uid, 3 exam_no, 13 l, 16 r, TIMESTAMP(@today - INTERVAL 11 DAY,'20:15:00') stamp
    UNION ALL
    SELECT 2 uid, 1 exam_no, 14 l, 12 r, TIMESTAMP(@today - INTERVAL 9 DAY,'20:15:00') stamp
    UNION ALL
    SELECT 2 uid, 2 exam_no, 11 l, 14 r, TIMESTAMP(@today - INTERVAL 7 DAY,'20:15:00') stamp
    UNION ALL
    SELECT 2 uid, 3 exam_no, 12 l, 18 r, TIMESTAMP(@today - INTERVAL 5 DAY,'20:15:00') stamp
    UNION ALL
    SELECT 2 uid, 1 exam_no, 15 l, 17 r, TIMESTAMP(@today - INTERVAL 3 DAY,'20:15:00') stamp
    UNION ALL
    SELECT 2 uid, 2 exam_no, 16 l, 20 r, TIMESTAMP(@today - INTERVAL 1 DAY,'20:15:00') stamp
) d JOIN exams e ON e.id = d.exam_no AND e.total_listening_questions = 20 AND e.total_reading_questions = 25
WHERE NOT EXISTS (SELECT 1 FROM exam_histories h WHERE h.user_id=d.uid)
    AND ((uid=1 AND @allow1) OR (uid=2 AND @allow2));

-- Dùng từ vựng có thật trong các phần đã học để tính điểm theo kỹ năng.
INSERT INTO mistakes (user_id,vocabulary_id,round_type,wrong_answer_submitted,created_at,create_at,update_at,
    duration_seconds,status,correct_streak_days,mastery_score,last_practiced_at,next_review_at,is_delete)
SELECT uid,vid,rnd,wrong_word,stamp,stamp,stamp + INTERVAL days_used DAY,
    5 + MOD(vid + rnd,12), CASE steps WHEN 0 THEN 'NEEDS_REVIEW' WHEN 4 THEN 'MASTERED' ELSE 'REVIEWED' END,
    LEAST(steps,3),steps/4,IF(steps=0,NULL,stamp + INTERVAL days_used DAY),
    CASE steps WHEN 4 THEN NULL WHEN 0 THEN stamp ELSE stamp + INTERVAL (days_used + IF(steps=1,1,3)) DAY END,0
FROM (
    SELECT a.*,CASE steps WHEN 4 THEN 11 WHEN 2 THEN 2 WHEN 1 THEN 1 ELSE 0 END days_used,
        ROW_NUMBER() OVER (PARTITION BY uid,vid,rnd ORDER BY stamp) n
    FROM (
        SELECT up.user_id uid, pv.vocabulary_id vid, s.order_index rnd, alt.word wrong_word, up.completed_at stamp,
            CASE WHEN DATEDIFF(@today,up.completed_at)>=12 AND MOD(pv.vocabulary_id+s.order_index,3)=0 THEN 4
                 WHEN MOD(pv.vocabulary_id+s.order_index,3)=1 THEN 2
                 WHEN MOD(pv.vocabulary_id+s.order_index,3)=2 THEN 1 ELSE 0 END steps
        FROM user_progress up JOIN sessions s ON s.id=up.session_id
        JOIN part_vocabularies pv ON pv.part_id=s.part_id
        JOIN part_vocabularies other ON other.part_id=pv.part_id AND other.order_index=pv.order_index+1
        JOIN vocabularies alt ON alt.id=other.vocabulary_id
        WHERE ((up.user_id=1 AND @allow1) OR (up.user_id=2 AND @allow2))
          AND up.status='FINISH' AND s.order_index IN (2,3,4,5,7,8,9,10)
          AND up.completed_at < @today - INTERVAL 3 DAY
          AND pv.order_index = 1 + MOD(s.order_index + s.part_id, 3)
          AND MOD(s.part_id*3+s.order_index,5) < 3
    ) a
) m WHERE m.n=1 AND NOT EXISTS (SELECT 1 FROM mistakes old WHERE old.user_id=m.uid);
