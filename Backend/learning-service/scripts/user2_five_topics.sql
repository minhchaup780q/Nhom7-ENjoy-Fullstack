-- Dữ liệu demo ENjoy. Áp dụng sau sample_stats.sql và user2_roadmap.sql trong một transaction.
-- Giữ Number, Describing things, Food and drink, Toys, Room ở cấp 1.
SET @placed = (SELECT MIN(completed_at) FROM placement_test_histories WHERE user_id=2);
SET @ready = @placed IS NOT NULL AND (SELECT COUNT(*) FROM user_progress
    WHERE user_id=2 AND session_id BETWEEN 11 AND 48 AND status='FINISH'
      AND create_by=2 AND update_by=2 AND completed_at=create_at AND update_at=create_at
      AND duration_seconds=60*(3+MOD(session_id,4)+MOD(FLOOR((session_id-1)/4)*3,5))) = 38;

-- Chỉ đổi trạng thái các bản ghi mẫu. Giữ nguyên thời gian và các trường lịch sử.
UPDATE user_progress u JOIN sessions s ON u.session_id=s.id JOIN parts p ON p.id=s.part_id
JOIN topics t ON t.id=p.topic_id
SET u.status='SKIPPED'
WHERE @ready AND u.user_id=2 AND t.level_id=1 AND t.id IN (2,3,4,5)
  AND u.session_id BETWEEN 11 AND 48 AND u.status='FINISH'
  AND u.create_by=2 AND u.update_by=2 AND u.completed_at=u.create_at AND u.update_at=u.create_at
  AND u.duration_seconds=60*(3+MOD(u.session_id,4)+MOD(FLOOR((u.session_id-1)/4)*3,5));

INSERT INTO user_progress (user_id,session_id,status,completed_at,duration_seconds,create_at,update_at,is_delete)
SELECT 2,s.id,'SKIPPED',@placed,0,@placed,@placed,0
FROM sessions s JOIN parts p ON p.id=s.part_id JOIN topics t ON t.id=p.topic_id
WHERE @ready AND t.level_id=1 AND t.id IN (9,10,12,13,14,15,16,17)
  AND t.is_published=1 AND p.is_published=1 AND s.is_published=1
  AND t.is_delete=0 AND p.is_delete=0 AND s.is_delete=0
  AND NOT EXISTS (SELECT 1 FROM user_progress u WHERE u.user_id=2 AND u.session_id=s.id);

SELECT t.id,t.title,COUNT(*) AS active_sessions,SUM(IF(u.status='FINISH',1,0)) AS finished
FROM sessions s JOIN parts p ON p.id=s.part_id JOIN topics t ON t.id=p.topic_id
LEFT JOIN user_progress u ON u.session_id=s.id AND u.user_id=2
WHERE t.level_id=1 AND t.is_published=1 AND p.is_published=1 AND s.is_published=1
  AND t.is_delete=0 AND p.is_delete=0 AND s.is_delete=0 AND COALESCE(u.status,'')<>'SKIPPED'
GROUP BY t.id,t.title ORDER BY t.id;
