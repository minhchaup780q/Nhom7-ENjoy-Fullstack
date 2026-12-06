UPDATE mistakes
SET status = 'REVIEWED',
    mastery_score = 0.75,
    next_review_at = DATE_ADD(last_practiced_at, INTERVAL 7 DAY)
WHERE status = 'MASTERED'
  AND correct_streak_days >= 3
  AND last_practiced_at IS NOT NULL;

UPDATE mistakes
SET next_review_at = DATE_ADD(last_practiced_at, INTERVAL 1 DAY),
    mastery_score = 0.25
WHERE status = 'REVIEWED'
  AND correct_streak_days = 1
  AND last_practiced_at IS NOT NULL;

UPDATE mistakes
SET next_review_at = DATE_ADD(last_practiced_at, INTERVAL 3 DAY),
    mastery_score = 0.5
WHERE status = 'REVIEWED'
  AND correct_streak_days = 2
  AND last_practiced_at IS NOT NULL;

UPDATE mistakes
SET next_review_at = DATE_ADD(last_practiced_at, INTERVAL 7 DAY),
    mastery_score = 0.75
WHERE status = 'REVIEWED'
  AND correct_streak_days = 3
  AND last_practiced_at IS NOT NULL;
