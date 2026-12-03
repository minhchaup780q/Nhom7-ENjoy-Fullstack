-- ============================================================
-- SAMPLE DATA FOR enjoy_learning_db
-- Topic: Sport (tạo mới)
-- PART 1: Sport 1 (part duy nhất)
-- 10 vocab + session 1..5
--   FLASHCARD, MATCH_WORD, SPEAKING, RE_ORDER, DRAG_DROP
-- Áp dụng AUTO_INCREMENT + LAST_INSERT_ID(), không gán ID cố định
-- ============================================================

USE `enjoy_learning_db`;

-- ------------------------------------------------------------
-- 0. LẤY LẠI level_id PRE_A1 (level đã tồn tại)
-- ------------------------------------------------------------
SET @level_pre_a1 := (
  SELECT id FROM levels WHERE code = 'PRE_A1' LIMIT 1
);

SELECT @level_pre_a1 AS level_pre_a1_id;

-- ------------------------------------------------------------
-- 1. TOPIC: Sport (tạo mới)
-- ------------------------------------------------------------
INSERT INTO `topics`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `description`, `order_index`, `thumbnail_url`, `title`, `level_id`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'Sports', 15,
 'https://example.com/placeholder-sport-thumbnail.webp',
 'Sport', @level_pre_a1);

SET @topic_sport := LAST_INSERT_ID();

SELECT @topic_sport AS topic_sport_id;

-- ------------------------------------------------------------
-- 2. PART: Sport 1
-- ------------------------------------------------------------
INSERT INTO `parts`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `title`, `topic_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1, 'Sport 1', @topic_sport);

SET @part_sport_1 := LAST_INSERT_ID();

SELECT @part_sport_1 AS part_sport_1_id;

-- ------------------------------------------------------------
-- 3. VOCABULARIES (10 từ)
-- ------------------------------------------------------------

-- catch a ball
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=catch+a+ball&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/catch_a_ball.webp',
 'bắt bóng', 'catch a ball');
SET @v_catch_a_ball := LAST_INSERT_ID();

-- hit a ball
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=hit+a+ball&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/hit_a_ball.webp',
 'đánh bóng', 'hit a ball');
SET @v_hit_a_ball := LAST_INSERT_ID();

-- kick a ball
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=kick+a+ball&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/kick_a_ball.webp',
 'đá bóng', 'kick a ball');
SET @v_kick_a_ball := LAST_INSERT_ID();

-- play baseball
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=play+baseball&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/play_baseball.webp',
 'chơi bóng chày', 'play baseball');
SET @v_play_baseball := LAST_INSERT_ID();

-- play basketball
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=play+basketball&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/play_basketball.webp',
 'chơi bóng rổ', 'play basketball');
SET @v_play_basketball := LAST_INSERT_ID();

-- play football
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=play+football&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/play_football.webp',
 'chơi bóng đá', 'play football');
SET @v_play_football := LAST_INSERT_ID();

-- ride a horse
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=ride+a+horse&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/ride_a_horse.webp',
 'cưỡi ngựa', 'ride a horse');
SET @v_ride_a_horse := LAST_INSERT_ID();

-- ride a skateboard
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=ride+a+skateboard&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/ride_a_skateboard.webp',
 'trượt ván', 'ride a skateboard');
SET @v_ride_a_skateboard := LAST_INSERT_ID();

-- run
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=run&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/run.webp',
 'chạy', 'run');
SET @v_run := LAST_INSERT_ID();

-- throw a ball
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=throw+a+ball&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/throw_a_ball.webp',
 'ném bóng', 'throw a ball');
SET @v_throw_a_ball := LAST_INSERT_ID();

-- ------------------------------------------------------------
-- 4. PART_VOCABULARIES (nối part Sport 1 với 10 vocab)
-- ------------------------------------------------------------
INSERT INTO `part_vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `part_id`, `vocabulary_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1,  @part_sport_1, @v_catch_a_ball),
(NOW(), 1, 0, NOW(), 1, 2,  @part_sport_1, @v_hit_a_ball),
(NOW(), 1, 0, NOW(), 1, 3,  @part_sport_1, @v_kick_a_ball),
(NOW(), 1, 0, NOW(), 1, 4,  @part_sport_1, @v_play_baseball),
(NOW(), 1, 0, NOW(), 1, 5,  @part_sport_1, @v_play_basketball),
(NOW(), 1, 0, NOW(), 1, 6,  @part_sport_1, @v_play_football),
(NOW(), 1, 0, NOW(), 1, 7,  @part_sport_1, @v_ride_a_horse),
(NOW(), 1, 0, NOW(), 1, 8,  @part_sport_1, @v_ride_a_skateboard),
(NOW(), 1, 0, NOW(), 1, 9,  @part_sport_1, @v_run),
(NOW(), 1, 0, NOW(), 1, 10, @part_sport_1, @v_throw_a_ball);

-- ------------------------------------------------------------
-- 5. SESSIONS (5 vòng)
-- ------------------------------------------------------------

-- Vòng 1: FLASHCARD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Flashcard sport vocabulary', 'FLASHCARD', 1, NULL,
 'Flashcard: Sport', @part_sport_1);

-- Vòng 2: MATCH_WORD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Match word sport vocabulary', 'MATCH_WORD', 2, NULL,
 'Match Word: Sport', @part_sport_1);

-- Vòng 3: SPEAKING
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Speaking sport vocabulary', 'SPEAKING', 3, NULL,
 'Speaking: Sport', @part_sport_1);

-- Vòng 4: RE_ORDER
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Re-order sport vocabulary', 'RE_ORDER', 4, NULL,
 'Re-order: Sport', @part_sport_1);

-- Vòng 5: DRAG_DROP
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Drag drop sport vocabulary', 'DRAG_DROP', 5,
 JSON_OBJECT(
  'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/drag_drop_sport_part1.webp',
  'audio_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/drag_drop_sport1.mp3',
  'coordinates', JSON_ARRAY(
    JSON_OBJECT('word','run',           'x',0.3942,'y',0.5639,'width',0.1563,'height',0.0889),
    JSON_OBJECT('word','kick a ball',   'x',0.373, 'y',0.2773,'width',0.1563,'height',0.0889),
    JSON_OBJECT('word','play football', 'x',0.0479,'y',0.0951,'width',0.1563,'height',0.0889),
    JSON_OBJECT('word','play baseball', 'x',0.6442,'y',0.0951,'width',0.1563,'height',0.0889),
    JSON_OBJECT('word','hit a ball',    'x',0.5205,'y',0.424, 'width',0.1563,'height',0.0889)
  )
),
 'Drag Drop: Sport', @part_sport_1);

-- ============================================================
-- SESSION 6: GRAMMAR  (order_index = 6)
-- ============================================================
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 NULL, 'GRAMMAR', 6,
 JSON_OBJECT(
  'title', 'Grammar: Present Continuous & Sports',
  'blocks', JSON_ARRAY(
    JSON_OBJECT('order', 1,  'type', 'TEXT_SPEECH', 'text', 'Let''s learn grammar!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let''s+learn+grammar!&type=2'),
    JSON_OBJECT('order', 2,  'type', 'EXPLANATION', 'text', 'We use the Present Continuous to ask and talk about what people are doing now.'),
    JSON_OBJECT('order', 3,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/grammar_part1_1.webp'),
    JSON_OBJECT('order', 4,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/grammar_part1_2.webp'),
    JSON_OBJECT('order', 5,  'type', 'TEXT_SPEECH', 'text', 'Quick check! Look and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Look+and+choose+the+correct+answer:&type=2'),
    JSON_OBJECT('order', 6,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/grammar_part1_3.webp'),
    JSON_OBJECT('order', 7,  'type', 'QUESTION',    'text', 'What [] she doing? - She is riding a skateboard.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+is+she+doing?+-+She+is+riding+a+skateboard.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','is','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','are','is_correct',FALSE))),
    JSON_OBJECT('order', 8,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/grammar_part1_4.webp'),
    JSON_OBJECT('order', 9,  'type', 'QUESTION',    'text', 'What [] they doing? - They are playing baseball.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+are+they+doing?+-+They+are+playing+baseball.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','are','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','am','is_correct',FALSE))),
    JSON_OBJECT('order', 10, 'type', 'TEXT_SPEECH', 'text', 'Next, Yes / No Questions!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Next,+Yes+No+Questions!&type=2'),
    JSON_OBJECT('order', 11, 'type', 'EXPLANATION', 'text', 'We use "Am/Is/Are + Subject + V-ing?" to ask if something is happening now.'),
    JSON_OBJECT('order', 12, 'type', 'EXPLANATION', 'text', 'For the second person - "you"'),
    JSON_OBJECT('order', 13, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/grammar_part1_5.webp'),
    JSON_OBJECT('order', 14, 'type', 'EXPLANATION', 'text', 'For the singular third person - "he/she"'),
    JSON_OBJECT('order', 15, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/grammar_part1_6.webp'),
    JSON_OBJECT('order', 16, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/grammar_part1_7.webp'),
    JSON_OBJECT('order', 17, 'type', 'EXPLANATION', 'text', 'For the plural third person - "they"'),
    JSON_OBJECT('order', 18, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/grammar_part1_8.webp'),
    JSON_OBJECT('order', 19, 'type', 'TEXT_SPEECH', 'text', 'Quick check! Look and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Look+and+choose+the+correct+answer:&type=2'),
    JSON_OBJECT('order', 20, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/grammar_part1_9.webp'),
    JSON_OBJECT('order', 21, 'type', 'QUESTION',    'text', '[] you catching it? - Yes, I am', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+you+catching+it?+-+Yes,+I+am&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Are','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','Am','is_correct',FALSE))),
    JSON_OBJECT('order', 22, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/grammar_part1_10.webp'),
    JSON_OBJECT('order', 23, 'type', 'QUESTION',    'text', '[] he catching the ball? - Yes, he is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+he+catching+the+ball?+-+Yes,+he+is.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Is','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','Are','is_correct',FALSE)))
  )
),
 'Grammar: Present Continuous & Sports', @part_sport_1);

-- ============================================================
-- SESSION 7: FILL_IN_BLANK  (order_index = 7)
-- ============================================================
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 NULL, 'FILL_IN_BLANK', 7,
 JSON_OBJECT(
  'title', 'Fill in Blank: Present Continuous & Sports',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'I''m [] the ball!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/fill_in_blank_part1_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I%27m+throwing+the+ball%21&type=2',
      'answer', 'throwing',
      'distractors', JSON_ARRAY('catching', 'riding')
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', '- What are you doing? - I''m [] a skateboard.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/fill_in_blank_part1_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+are+you+doing%3F+-+I%27m+riding+a+skateboard.&type=2',
      'answer', 'riding',
      'distractors', JSON_ARRAY('catching', 'running')
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'She''s playing [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/fill_in_blank_part1_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She%27s+playing+basketball.&type=2',
      'answer', 'basketball',
      'distractors', JSON_ARRAY('baseball', 'football')
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Cassie is [] the ball.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/fill_in_blank_part1_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Cassie+is+catching+the+ball.&type=2',
      'answer', 'catching',
      'distractors', JSON_ARRAY('hitting', 'kicking')
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', '- Are you playing [], Dino? - Yes, I am.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/fill_in_blank_part1_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+you+playing+football%2C+Dino%3F+-+Yes%2C+I+am.&type=2',
      'answer', 'football',
      'distractors', JSON_ARRAY('baseball', 'basketball')
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Lula is [] the ball.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/fill_in_blank_part1_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Lula+is+kicking+the+ball.&type=2',
      'answer', 'kicking',
      'distractors', JSON_ARRAY('catching', 'throwing')
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'I''m [] the ball now!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/fill_in_blank_part1_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I%27m+hitting+the+ball+now%21&type=2',
      'answer', 'hitting',
      'distractors', JSON_ARRAY('playing', 'throwing')
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', '- What is he doing? - He''s playing [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/fill_in_blank_part1_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+is+he+doing%3F+-+He%27s+playing+baseball.&type=2',
      'answer', 'baseball',
      'distractors', JSON_ARRAY('basketball', 'football')
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', '- Is she riding a []? - Yes, she is.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/fill_in_blank_part1_9.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+she+riding+a+horse%3F+-+Yes%2C+she+is.&type=2',
      'answer', 'horse',
      'distractors', JSON_ARRAY('skateboard', 'ball')
    ),
    JSON_OBJECT(
      'order', 10,
      'sentence', '- What is she doing? - She''s [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/fill_in_blank_part1_10.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+is+she+doing%3F+-+She%27s+running.&type=2',
      'answer', 'running',
      'distractors', JSON_ARRAY('riding', 'catching')
    )
  )
),
 'Fill in Blank: Present Continuous & Sports', @part_sport_1);

-- ============================================================
-- SESSION 8: RE_ORDER_SENTENCE  (order_index = 8)
-- ============================================================
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 NULL, 'RE_ORDER_SENTENCE', 8,
 JSON_OBJECT(
  'title', 'Re-order Sentence: Sports & Present Continuous',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'I''m throwing the ball!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/re_order_part1_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I%27m+throwing+the+ball%21&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'What are you doing? - I''m riding a skateboard.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/re_order_part1_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+are+you+doing%3F+-+I%27m+riding+a+skateboard.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'She''s playing basketball.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/re_order_part1_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She%27s+playing+basketball.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Cassie is catching the ball.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/re_order_part1_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Cassie+is+catching+the+ball.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Are you playing football, Dino? - Yes, I am.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/re_order_part1_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+you+playing+football%2C+Dino%3F+-+Yes%2C+I+am.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Lula is kicking the ball.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/re_order_part1_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Lula+is+kicking+the+ball.&type=2'
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'I''m hitting the ball now!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/re_order_part1_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I%27m+hitting+the+ball+now%21&type=2'
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'What is he doing? - He''s playing baseball.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/re_order_part1_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+is+he+doing%3F+-+He%27s+playing+baseball.&type=2'
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', 'Is she riding a horse? - Yes, she is.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/re_order_part1_9.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+she+riding+a+horse%3F+-+Yes%2C+she+is.&type=2'
    ),
    JSON_OBJECT(
      'order', 10,
      'sentence', 'What is she doing? - She''s running.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/re_order_part1_10.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+is+she+doing%3F+-+She%27s+running.&type=2'
    )
  )
),
 'Re-order Sentence: Sports & Present Continuous', @part_sport_1);

-- ============================================================
-- SESSION 9: SPEAKING_SENTENCE  (order_index = 9)
-- ============================================================
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 NULL, 'SPEAKING_SENTENCE', 9,
 JSON_OBJECT(
  'title', 'Speaking Sentence: Sports',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'She is riding a skateboard.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/speaking_part1_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+is+riding+a+skateboard.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'They are playing basketball.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/speaking_part1_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+are+playing+basketball.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'What are you doing?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/speaking_part1_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+are+you+doing%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Are they playing football?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/speaking_part1_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+they+playing+football%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Is she riding a horse?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/speaking_part1_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+she+riding+a+horse%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'She is throwing the ball.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/speaking_part1_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+is+throwing+the+ball.&type=2'
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'What is he doing?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/speaking_part1_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+is+he+doing%3F&type=2'
    )
  )
),
 'Speaking Sentence: Sports', @part_sport_1);

-- ============================================================
-- SESSION 10: CONVERSATION  (order_index = 10)
-- ============================================================
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 NULL, 'CONVERSATION', 10,
 JSON_OBJECT(
  'title', 'Conversation: Sports',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'question', JSON_OBJECT('type', 'question', 'text', 'What are you doing?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+are+you+doing%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'I''m riding a skateboard.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I%27m+riding+a+skateboard.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, I am.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+I+am.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 2,
      'question', JSON_OBJECT('type', 'question', 'text', 'What''s she doing?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What%27s+she+doing%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'She''s throwing a ball.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=She%27s+throwing+a+ball.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, she is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+she+is.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 3,
      'question', JSON_OBJECT('type', 'question', 'text', 'Is he playing basketball?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+he+playing+basketball%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, he is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+he+is.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, he does.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+he+does.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 4,
      'question', JSON_OBJECT('type', 'question', 'text', 'Are you kicking a ball?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+you+kicking+a+ball%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'No, I''m not.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+I%27m+not.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, I am.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+I+am.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 5,
      'question', JSON_OBJECT('type', 'question', 'text', 'What are they doing?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+are+they+doing%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'They''re playing baseball.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=They%27re+playing+baseball.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, they aren''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+they+aren%27t.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 6,
      'question', JSON_OBJECT('type', 'question', 'text', 'Are they running?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+they+running%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, they are.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+they+are.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, they aren''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+they+aren%27t.&type=2', 'is_correct', FALSE)
      )
    )
  )
),
 'Conversation: Sports', @part_sport_1);