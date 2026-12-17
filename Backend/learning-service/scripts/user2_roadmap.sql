-- Dữ liệu mẫu cục bộ cho user 2. Chạy riêng trong transaction sau sample_stats.sql.
-- Chỉ áp dụng cho 5 chủ đề chưa học và khi chưa có bài kiểm tra đầu vào.
SET @start_at = (SELECT MIN(completed_at) - INTERVAL 1 DAY FROM user_progress WHERE user_id=2 AND status='FINISH');
SET @eligible = @start_at IS NOT NULL
    AND NOT EXISTS (SELECT 1 FROM placement_test_histories WHERE user_id=2)
    AND NOT EXISTS (SELECT 1 FROM user_progress up JOIN sessions s ON s.id=up.session_id
        JOIN parts p ON p.id=s.part_id WHERE up.user_id=2 AND p.topic_id IN (8,11,12,13,14))
    AND (SELECT COUNT(*) FROM topics WHERE level_id=1 AND (id,title) IN
        ((8,'Toys'),(11,'Room'),(12,'Things in the house'),(13,'Clothes'),(14,'Action'))) = 5;

-- Ba nhóm điểm theo thứ tự lưu trong PlacementTestServiceImpl: nghe, nối từ, ngữ pháp.
INSERT INTO placement_test_histories
    (user_id,total_questions,vocab_correct,vocab_total,grammar_correct,grammar_total,speaking_correct,speaking_total,
     completed_at,create_at,update_at,is_delete)
SELECT 2,18,4,6,6,6,4,6,@start_at,@start_at,@start_at,0 WHERE @eligible;
SET @history = IF(ROW_COUNT()=1,LAST_INSERT_ID(),NULL);

INSERT INTO placement_test_details
    (history_id,round,topic_id,topic_title,correct_answer,user_answer,is_correct,create_at,update_at,is_delete)
SELECT @history,d.r,t.id,t.title,d.expected,d.given,d.passed,@start_at,@start_at,0
FROM (
    SELECT 1 r,8 topic,'toy' expected,'option-vocab-022' given,0 passed
    UNION ALL SELECT 1,8,'ship','option-vocab-023',1
    UNION ALL SELECT 1,11,'bedroom','option-vocab-029',1
    UNION ALL SELECT 1,12,'armchair','option-vocab-032',0
    UNION ALL SELECT 1,13,'boots','option-vocab-033',1
    UNION ALL SELECT 1,14,'clean','option-vocab-035',1
    UNION ALL SELECT 2,8,'plane = máy bay','meaning-vocab-022',1
    UNION ALL SELECT 2,8,'computer = máy tính','meaning-vocab-024',1
    UNION ALL SELECT 2,11,'living room = phòng khách','meaning-vocab-030',1
    UNION ALL SELECT 2,12,'bed = cái giường','meaning-vocab-032',1
    UNION ALL SELECT 2,13,'cap = mũ lưỡi trai','meaning-vocab-034',1
    UNION ALL SELECT 2,14,'close = đóng','meaning-vocab-036',1
    UNION ALL SELECT 3,8,'Whose','Whose',1
    UNION ALL SELECT 3,8,'What does Lucy want?','What does Lucy want?',1
    UNION ALL SELECT 3,11,'Let''s open the door!','Open door!',0
    UNION ALL SELECT 3,12,'There''s a lamp between the bed and the armchair.','There''s a lamp between the bed and the armchair.',1
    UNION ALL SELECT 3,13,'He is wearing a red cap.','He is wearing a red cap.',1
    UNION ALL SELECT 3,14,'Close the door, please.','Close please door.',0
) d JOIN topics t ON t.id=d.topic WHERE @history IS NOT NULL;

-- Chỉ miễn nhóm vòng trả lời đúng toàn bộ, không ghi đè vòng đã học.
INSERT INTO user_progress (user_id,session_id,status,completed_at,duration_seconds,create_at,update_at,is_delete)
SELECT 2,s.id,'SKIPPED',@start_at,0,@start_at,@start_at,0
FROM (
    SELECT topic_id, (round=3) AS grammar_part
    FROM placement_test_details WHERE history_id=@history
    GROUP BY topic_id,(round=3) HAVING MIN(is_correct+0)=1
) passed
JOIN parts p ON p.topic_id=passed.topic_id AND p.is_delete=0 AND p.is_published=1
JOIN sessions s ON s.part_id=p.id AND s.is_delete=0 AND s.is_published=1
    AND (s.order_index>=6)=passed.grammar_part
WHERE NOT EXISTS (SELECT 1 FROM user_progress up WHERE up.user_id=2 AND up.session_id=s.id);

SELECT user_id,status,COUNT(*) FROM user_progress WHERE user_id IN (1,2) GROUP BY user_id,status;
SELECT t.title,COUNT(*) FROM user_progress up JOIN sessions s ON s.id=up.session_id
JOIN parts p ON p.id=s.part_id JOIN topics t ON t.id=p.topic_id
WHERE up.user_id=2 AND up.status='SKIPPED' GROUP BY t.id;
