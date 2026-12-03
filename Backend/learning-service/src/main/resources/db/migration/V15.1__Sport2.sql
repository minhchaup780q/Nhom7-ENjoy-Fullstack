-- ============================================================
-- SAMPLE DATA FOR enjoy_learning_db
-- Topic: Sport (đã tồn tại)
-- PART 2: Sport 2 (order_index = 2)
-- 10 vocab + session 1..5
--   FLASHCARD, MATCH_WORD, SPEAKING, RE_ORDER, DRAG_DROP
-- Chạy chung session với file part 1 (topic + part 1 đã có)
-- Áp dụng AUTO_INCREMENT + LAST_INSERT_ID(), không gán ID cố định
-- ============================================================

USE `enjoy_learning_db`;

-- ------------------------------------------------------------
-- 0. LẤY LẠI topic_id CỦA SPORT (topic đã tồn tại)
-- ------------------------------------------------------------
SET @topic_sport := (
  SELECT id FROM topics WHERE title = 'Sport' LIMIT 1
);

SELECT @topic_sport AS topic_sport_id;

-- ------------------------------------------------------------
-- 1. TẠO PART 2: Sport 2
-- ------------------------------------------------------------
INSERT INTO `parts`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `title`, `topic_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 2, 'Sport 2', @topic_sport);

SET @part_sport_2 := LAST_INSERT_ID();

SELECT @part_sport_2 AS part_sport_2_id;

-- ------------------------------------------------------------
-- 2. VOCABULARIES (10 từ)
-- ------------------------------------------------------------

-- draw
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=draw&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/draw.webp',
 'vẽ', 'draw');
SET @v_draw := LAST_INSERT_ID();

-- paint
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=paint&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/paint.webp',
 'tô màu', 'paint');
SET @v_paint := LAST_INSERT_ID();

-- play badminton
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=play+badminton&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/play_badminton.webp',
 'chơi cầu lông', 'play badminton');
SET @v_play_badminton := LAST_INSERT_ID();

-- play hockey
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=play+hockey&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/play_hockey.webp',
 'chơi khúc côn cầu', 'play hockey');
SET @v_play_hockey := LAST_INSERT_ID();

-- play tennis
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=play+tennis&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/play_tennis.webp',
 'chơi quần vợt', 'play tennis');
SET @v_play_tennis := LAST_INSERT_ID();

-- play the guitar
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=play+the+guitar&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/play_the_guitar.webp',
 'chơi đàn ghi-ta', 'play the guitar');
SET @v_play_the_guitar := LAST_INSERT_ID();

-- play the piano
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=play+the+piano&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/play_the_piano.webp',
 'chơi đàn piano', 'play the piano');
SET @v_play_the_piano := LAST_INSERT_ID();

-- ride a bike
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=ride+a+bike&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/ride_a_bike.webp',
 'đạp xe đạp', 'ride a bike');
SET @v_ride_a_bike := LAST_INSERT_ID();

-- swim
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=swim&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/swim.webp',
 'bơi lội', 'swim');
SET @v_swim := LAST_INSERT_ID();

-- watch television
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=watch+television&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/watch_television.webp',
 'xem tivi', 'watch television');
SET @v_watch_television := LAST_INSERT_ID();

-- ------------------------------------------------------------
-- 3. PART_VOCABULARIES (nối part Sport 2 với 10 vocab)
-- ------------------------------------------------------------
INSERT INTO `part_vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `part_id`, `vocabulary_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1,  @part_sport_2, @v_draw),
(NOW(), 1, 0, NOW(), 1, 2,  @part_sport_2, @v_paint),
(NOW(), 1, 0, NOW(), 1, 3,  @part_sport_2, @v_play_badminton),
(NOW(), 1, 0, NOW(), 1, 4,  @part_sport_2, @v_play_hockey),
(NOW(), 1, 0, NOW(), 1, 5,  @part_sport_2, @v_play_tennis),
(NOW(), 1, 0, NOW(), 1, 6,  @part_sport_2, @v_play_the_guitar),
(NOW(), 1, 0, NOW(), 1, 7,  @part_sport_2, @v_play_the_piano),
(NOW(), 1, 0, NOW(), 1, 8,  @part_sport_2, @v_ride_a_bike),
(NOW(), 1, 0, NOW(), 1, 9,  @part_sport_2, @v_swim),
(NOW(), 1, 0, NOW(), 1, 10, @part_sport_2, @v_watch_television);

-- ------------------------------------------------------------
-- 4. SESSIONS (5 vòng)
-- ------------------------------------------------------------

-- Vòng 1: FLASHCARD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Flashcard sport vocabulary', 'FLASHCARD', 1, NULL,
 'Flashcard: Sport', @part_sport_2);

-- Vòng 2: MATCH_WORD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Match word sport vocabulary', 'MATCH_WORD', 2, NULL,
 'Match Word: Sport', @part_sport_2);

-- Vòng 3: SPEAKING
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Speaking sport vocabulary', 'SPEAKING', 3, NULL,
 'Speaking: Sport', @part_sport_2);

-- Vòng 4: RE_ORDER
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Re-order sport vocabulary', 'RE_ORDER', 4, NULL,
 'Re-order: Sport', @part_sport_2);

-- Vòng 5: DRAG_DROP
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Drag drop sport vocabulary', 'DRAG_DROP', 5,
 JSON_OBJECT(
  'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/drag_drop_part2.webp',
  'audio_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/drag_drop_sport2.mp3',
  'coordinates', JSON_ARRAY(
    JSON_OBJECT('word','Alex', 'x',0.328, 'y',0.1217,'width',0.1288,'height',0.0689),
    JSON_OBJECT('word','Tom',  'x',0.6505,'y',0.0439,'width',0.1288,'height',0.0689),
    JSON_OBJECT('word','May',  'x',0.5354,'y',0.2906,'width',0.1288,'height',0.0689),
    JSON_OBJECT('word','Anna', 'x',0.188, 'y',0.3773,'width',0.1288,'height',0.0689),
    JSON_OBJECT('word','Hugo', 'x',0.8105,'y',0.4417,'width',0.1288,'height',0.0689)
  )
),
 'Drag Drop: Sport', @part_sport_2);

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
  'title', 'Grammar: Can for Ability',
  'blocks', JSON_ARRAY(
    JSON_OBJECT('order', 1,  'type', 'TEXT_SPEECH', 'text', 'Let''s learn grammar!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let''s+learn+grammar!&type=2'),
    JSON_OBJECT('order', 2,  'type', 'EXPLANATION', 'text', 'We use "can" to talk about what people can do.'),
    JSON_OBJECT('order', 3,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/grammar_part2_1.webp'),
    JSON_OBJECT('order', 4,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/grammar_part2_2.webp'),
    JSON_OBJECT('order', 5,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/grammar_part2_3.webp'),
    JSON_OBJECT('order', 6,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/grammar_part2_4.webp'),
    JSON_OBJECT('order', 7,  'type', 'TEXT_SPEECH', 'text', 'Quick check! Look and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Look+and+choose+the+correct+answer:&type=2'),
    JSON_OBJECT('order', 8,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/grammar_part2_5.webp'),
    JSON_OBJECT('order', 9,  'type', 'QUESTION',    'text', 'I [] play tennis.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+can+play+tennis.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','can','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','can''t','is_correct',FALSE))),
    JSON_OBJECT('order', 10, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/grammar_part2_6.webp'),
    JSON_OBJECT('order', 11, 'type', 'QUESTION',    'text', 'They [] play hockey.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+can%27t+play+hockey.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','can''t','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','can','is_correct',FALSE))),
    JSON_OBJECT('order', 12, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/grammar_part2_7.webp'),
    JSON_OBJECT('order', 13, 'type', 'QUESTION',    'text', 'He [] ride a bike.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+can+ride+a+bike.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','can','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','can''t','is_correct',FALSE)))
  )
),
 'Grammar: Can for Ability', @part_sport_2);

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
  'title', 'Fill in Blank: Can for Ability',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'I [] play the guitar.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/fill_in_blank_part2_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+can+play+the+guitar.&type=2',
      'answer', 'can',
      'distractors', JSON_ARRAY('can''t')
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'He [] swim.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/fill_in_blank_part2_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+can%27t+swim.&type=2',
      'answer', 'can''t',
      'distractors', JSON_ARRAY('can')
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'She [] ride a bike.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/fill_in_blank_part2_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+can+ride+a+bike.&type=2',
      'answer', 'can',
      'distractors', JSON_ARRAY('can''t')
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'They [] play badminton.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/fill_in_blank_part2_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+can%27t+play+badminton.&type=2',
      'answer', 'can''t',
      'distractors', JSON_ARRAY('can')
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'I [] play hockey.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/fill_in_blank_part2_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+can+play+hockey.&type=2',
      'answer', 'can',
      'distractors', JSON_ARRAY('can''t')
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'She [] draw.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/fill_in_blank_part2_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+can+draw.&type=2',
      'answer', 'can',
      'distractors', JSON_ARRAY('can''t')
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', '[] she play badminton? - Yes, she can.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/fill_in_blank_part2_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+she+play+badminton%3F+-+Yes%2C+she+can.&type=2',
      'answer', 'Can',
      'distractors', JSON_ARRAY('Does', 'Is')
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'Can he swim? - No, he [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/fill_in_blank_part2_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+he+swim%3F+-+No%2C+he+can%27t.&type=2',
      'answer', 'can''t',
      'distractors', JSON_ARRAY('doesn''t', 'isn''t')
    )
  )
),
 'Fill in Blank: Can for Ability', @part_sport_2);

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
  'title', 'Re-order Sentence: can for Ability (Challenge 2)',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'He can play badminton.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/re_order_part2_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+can+play+badminton.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'She can''t ride a bike.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/re_order_part2_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+can%27t+ride+a+bike.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'No, they can''t.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/re_order_part2_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+they+can%27t.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'I can play the piano.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/re_order_part2_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+can+play+the+piano.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'She can''t play hockey.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/re_order_part2_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+can%27t+play+hockey.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Yes, he can.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/re_order_part2_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+he+can.&type=2'
    )
  )
),
 'Re-order Sentence: can for Ability (Challenge 2)', @part_sport_2);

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
  'title', 'Speaking Sentence: Sports & Abilities',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'I can ride a bike.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/speaking_part2_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+can+ride+a+bike.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'He can''t play hockey.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/speaking_part2_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+can%27t+play+hockey.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Can she play baseball?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/speaking_part2_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+she+play+baseball%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'They can draw.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/speaking_part2_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+can+draw.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Can you ride a horse?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/speaking_part2_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+you+ride+a+horse%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'She can''t ride her skateboard.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Sport/speaking_part2_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+can%27t+ride+her+skateboard.&type=2'
    )
  )
),
 'Speaking Sentence: Sports & Abilities', @part_sport_2);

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
  'title', 'Conversation: Can for Ability',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'question', JSON_OBJECT('type', 'question', 'text', 'That''s great!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=That%27s+great%21&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'He can play the piano.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+can+play+the+piano.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'He can''t play the piano.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+can%27t+play+the+piano.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 2,
      'question', JSON_OBJECT('type', 'question', 'text', 'Can she swim?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+she+swim%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'No, she can''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+she+can%27t.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'She can''t swim now.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+can%27t+swim+now.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 3,
      'question', JSON_OBJECT('type', 'question', 'text', 'Let''s play together!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let%27s+play+together%21&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'They can play tennis.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+can+play+tennis.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Can they play tennis?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+they+play+tennis%3F&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 4,
      'question', JSON_OBJECT('type', 'question', 'text', 'Great!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Great%21&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'I can draw.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+can+draw.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'I can''t draw.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+can%27t+draw.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 5,
      'question', JSON_OBJECT('type', 'question', 'text', 'Can they watch television?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+they+watch+television%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'No, they can''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+they+can%27t.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, they can.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+they+can.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 6,
      'question', JSON_OBJECT('type', 'question', 'text', 'That''s ok! We can help.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=That%27s+ok%21+We+can+help.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'He can''t ride a bike.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+can%27t+ride+a+bike.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'He can ride a bike.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+can+ride+a+bike.&type=2', 'is_correct', FALSE)
      )
    )
  )
),
 'Conversation: Can for Ability', @part_sport_2);