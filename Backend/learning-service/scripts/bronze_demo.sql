-- Local demo only. Run in enjoy_learning_db in one session with UTF-8.
-- These profiles have no login account. Existing scores are preserved.
SET @season = (SELECT id FROM tournaments WHERE status='ACTIVE'
    AND NOW() BETWEEN start_date AND end_date AND COALESCE(is_delete,0)=0);
CREATE TEMPORARY TABLE bronze_samples (
    email VARCHAR(100) PRIMARY KEY, nickname VARCHAR(100), xp INT, minutes_ago INT
) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
INSERT INTO bronze_samples VALUES
    ('bronze1@enjoy.example.invalid', 'Mây Nhỏ', 145, 20),
    ('bronze2@enjoy.example.invalid', 'Minh Khoa', 375, 193),
    ('bronze3@enjoy.example.invalid', 'Bắp Rang', 95, 366),
    ('bronze4@enjoy.example.invalid', 'Linh Chi', 510, 539),
    ('bronze5@enjoy.example.invalid', 'Sói Con', 180, 712),
    ('bronze6@enjoy.example.invalid', 'Tú Anh', 320, 885),
    ('bronze7@enjoy.example.invalid', 'Gấu Trúc', 25, 1058),
    ('bronze8@enjoy.example.invalid', 'Gia Hân', 265, 1231),
    ('bronze9@enjoy.example.invalid', 'Bảo Nam', 435, 1404),
    ('bronze10@enjoy.example.invalid', 'Cá Heo', 85, 1577),
    ('bronze11@enjoy.example.invalid', 'Mèo Mướp', 225, 1750),
    ('bronze12@enjoy.example.invalid', 'Khánh Vy', 60, 23),
    ('bronze13@enjoy.example.invalid', 'Sóc Nâu', 125, 196),
    ('bronze14@enjoy.example.invalid', 'Tuấn Kiệt', 295, 369),
    ('bronze15@enjoy.example.invalid', 'Bông Gòn', 10, 542),
    ('bronze16@enjoy.example.invalid', 'Hải Đăng', 195, 715),
    ('bronze17@enjoy.example.invalid', 'Dâu Tây', 75, 888),
    ('bronze18@enjoy.example.invalid', 'Ngọc Mai', 345, 1061),
    ('bronze19@enjoy.example.invalid', 'Đậu Xanh', 40, 1234),
    ('bronze20@enjoy.example.invalid', 'An Nhiên', 160, 1407),
    ('bronze21@enjoy.example.invalid', 'Bin Bin', 55, 1580),
    ('bronze22@enjoy.example.invalid', 'Thỏ Trắng', 110, 1753),
    ('bronze23@enjoy.example.invalid', 'Hoàng Phúc', 245, 26),
    ('bronze24@enjoy.example.invalid', 'Mít Ướt', 15, 199),
    ('bronze25@enjoy.example.invalid', 'Quỳnh Anh', 205, 372),
    ('bronze26@enjoy.example.invalid', 'Cún Bông', 35, 545);

INSERT INTO enjoy_user_db.user (email, username, role, is_delete, create_at, update_at)
SELECT b.email, b.nickname, 'ROLE_PARENT', 0, t.start_date, NOW()
FROM bronze_samples b JOIN tournaments t ON t.id=@season
WHERE NOT EXISTS (SELECT 1 FROM enjoy_user_db.user u WHERE u.email=b.email);

INSERT INTO user_rank_profiles
    (user_id, username, current_rank, highest_rank, total_xp, top1_count,
     current_streak, longest_streak, is_delete, create_at, update_at)
SELECT u.id, u.username, 'BRONZE', 'BRONZE', b.xp, 0, 0, 0, 0, t.start_date, NOW()
FROM bronze_samples b JOIN tournaments t ON t.id=@season
JOIN enjoy_user_db.user u ON u.email=b.email AND u.username=b.nickname
WHERE u.account_id IS NULL AND u.is_delete=0
  AND NOT EXISTS (SELECT 1 FROM user_rank_profiles p WHERE p.user_id=u.id);

INSERT INTO leaderboard_entries
    (tournament_id, user_id, username, rank_tier, weekly_xp, last_xp_updated_at,
     is_delete, create_at, update_at)
SELECT t.id, u.id, u.username, p.current_rank, b.xp,
       GREATEST(t.start_date, NOW() - INTERVAL b.minutes_ago MINUTE), 0, t.start_date, NOW()
FROM bronze_samples b JOIN tournaments t ON t.id=@season
JOIN enjoy_user_db.user u ON u.email=b.email AND u.username=b.nickname
JOIN user_rank_profiles p ON p.user_id=u.id AND p.current_rank='BRONZE'
WHERE u.account_id IS NULL AND u.is_delete=0 AND p.is_delete=0
  AND NOT EXISTS (SELECT 1 FROM leaderboard_entries e
                  WHERE e.tournament_id=t.id AND e.user_id=u.id);

SELECT @season, COUNT(*), MIN(weekly_xp), MAX(weekly_xp)
FROM leaderboard_entries WHERE tournament_id=@season AND rank_tier='BRONZE';
DROP TEMPORARY TABLE bronze_samples;
