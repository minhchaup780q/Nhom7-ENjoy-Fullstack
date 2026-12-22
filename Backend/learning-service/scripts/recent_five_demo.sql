-- Thêm 5 bài mẫu sau lần thi gần nhất, không cập nhật lịch sử và mục tiêu cũ.
SET @end_at=NOW(6);
INSERT INTO exam_histories (user_id,exam_id,completed_at,create_at,update_at,is_delete,total_correct,total_questions,
    listening_shields,reading_shields,answers_payload,part_scores_payload)
SELECT uid,e.id,stamp,stamp,stamp,0,l+r,45,
    CASE WHEN l>=18 THEN 5 WHEN l>=16 THEN 4 WHEN l>=13 THEN 3 WHEN l>=11 THEN 2 ELSE 1 END,
    CASE WHEN r>=21 THEN 5 WHEN r>=19 THEN 4 WHEN r>=16 THEN 3 WHEN r>=13 THEN 2 ELSE 1 END,
    '{"sample":"demo-recent-five-v1","listening":{},"reading":{}}',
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
    SELECT scores.*, TIMESTAMPADD(MICROSECOND,
        FLOOR(TIMESTAMPDIFF(MICROSECOND, latest, @end_at) * seq / 5),latest) stamp
    FROM (
        SELECT 1 uid, 1 seq, 3 exam_no, 17 l, 20 r
        UNION ALL SELECT 1,2,1,18,24
        UNION ALL SELECT 1,3,2,15,22
        UNION ALL SELECT 1,4,3,18,18
        UNION ALL SELECT 1,5,1,19,23
        UNION ALL SELECT 2,1,1,17,20
        UNION ALL SELECT 2,2,2,16,24
        UNION ALL SELECT 2,3,3,19,20
        UNION ALL SELECT 2,4,1,16,21
        UNION ALL SELECT 2,5,2,18,22
    ) scores JOIN (
        SELECT user_id, MAX(completed_at) latest FROM exam_histories
        WHERE user_id IN (1,2) GROUP BY user_id
        HAVING MAX(completed_at)<@end_at - INTERVAL 5 SECOND
           AND SUM(IF(JSON_VALUE(answers_payload,'$.sample')='demo-recent-five-v1',1,0))=0
    ) prior ON prior.user_id=scores.uid
) d JOIN exams e ON e.id=d.exam_no AND e.total_listening_questions=20 AND e.total_reading_questions=25
ORDER BY uid,seq;
