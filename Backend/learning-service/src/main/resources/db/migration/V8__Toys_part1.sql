-- ============================================================
-- SAMPLE DATA FOR enjoy_learning_db
-- Topic: Toys (tạo mới)
-- Part 1: Toys 1 (part duy nhất)
-- 9 vocab + session 1..5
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
-- 1. TOPIC: Toys (tạo mới)
-- ------------------------------------------------------------
INSERT INTO `topics`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `description`, `order_index`, `thumbnail_url`, `title`, `level_id`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'Toys', 8,
 'https://example.com/placeholder-toys-thumbnail.webp',
 'Toys', @level_pre_a1);

SET @topic_toys := LAST_INSERT_ID();

SELECT @topic_toys AS topic_toys_id;

-- ------------------------------------------------------------
-- 2. PART: Toys 1
-- ------------------------------------------------------------
INSERT INTO `parts`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `title`, `topic_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1, 'Toys 1', @topic_toys);

SET @part_toys_1 := LAST_INSERT_ID();

SELECT @part_toys_1 AS part_toys_1_id;

-- ------------------------------------------------------------
-- 3. VOCABULARIES (9 từ)
-- ------------------------------------------------------------

-- toy
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=toy&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/toy.webp',
 'đồ chơi', 'toy');
SET @v_toy := LAST_INSERT_ID();

-- plane
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=plane&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/plane.webp',
 'máy bay', 'plane');
SET @v_plane := LAST_INSERT_ID();

-- kite
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=kite&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/kite.webp',
 'cái diều', 'kite');
SET @v_kite := LAST_INSERT_ID();

-- doll
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=doll&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/doll.webp',
 'búp bê', 'doll');
SET @v_doll := LAST_INSERT_ID();

-- robot
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=robot&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/robot.webp',
 'người máy', 'robot');
SET @v_robot := LAST_INSERT_ID();

-- ball
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=ball&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/ball.webp',
 'quả bóng', 'ball');
SET @v_ball := LAST_INSERT_ID();

-- house
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=house&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/house.webp',
 'ngôi nhà', 'house');
SET @v_house := LAST_INSERT_ID();

-- car
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=car&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/car.webp',
 'xe ô tô', 'car');
SET @v_car := LAST_INSERT_ID();

-- favourite
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=favourite&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/favourite.webp',
 'yêu thích', 'favourite');
SET @v_favourite := LAST_INSERT_ID();

-- ------------------------------------------------------------
-- 4. PART_VOCABULARIES (nối part Toys 1 với 9 vocab)
-- ------------------------------------------------------------
INSERT INTO `part_vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `part_id`, `vocabulary_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1, @part_toys_1, @v_toy),
(NOW(), 1, 0, NOW(), 1, 2, @part_toys_1, @v_plane),
(NOW(), 1, 0, NOW(), 1, 3, @part_toys_1, @v_kite),
(NOW(), 1, 0, NOW(), 1, 4, @part_toys_1, @v_doll),
(NOW(), 1, 0, NOW(), 1, 5, @part_toys_1, @v_robot),
(NOW(), 1, 0, NOW(), 1, 6, @part_toys_1, @v_ball),
(NOW(), 1, 0, NOW(), 1, 7, @part_toys_1, @v_house),
(NOW(), 1, 0, NOW(), 1, 8, @part_toys_1, @v_car),
(NOW(), 1, 0, NOW(), 1, 9, @part_toys_1, @v_favourite);

-- ------------------------------------------------------------
-- 5. SESSIONS (5 vòng)
-- ------------------------------------------------------------

-- Vòng 1: FLASHCARD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Flashcard toys vocabulary', 'FLASHCARD', 1, NULL,
 'Flashcard: Toys', @part_toys_1);

-- Vòng 2: MATCH_WORD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Match word toys vocabulary', 'MATCH_WORD', 2, NULL,
 'Match Word: Toys', @part_toys_1);

-- Vòng 3: SPEAKING
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Speaking toys vocabulary', 'SPEAKING', 3, NULL,
 'Speaking: Toys', @part_toys_1);

-- Vòng 4: RE_ORDER
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Re-order toys vocabulary', 'RE_ORDER', 4, NULL,
 'Re-order: Toys', @part_toys_1);

-- Vòng 5: DRAG_DROP
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Drag drop toys vocabulary', 'DRAG_DROP', 5,
 JSON_OBJECT(
  'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/drag_drop_toys_part1.webp',
  'audio_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/drag_drop_toys.mp3',
  'coordinates', JSON_ARRAY(
    JSON_OBJECT('word','orange', 'x',0,     'y',0.3559,'width',0.0975,'height',0.0619),
    JSON_OBJECT('word','red',    'x',0.1681,'y',0.3352,'width',0.0975,'height',0.0619),
    JSON_OBJECT('word','green',  'x',0.5617,'y',0.3127,'width',0.0975,'height',0.0619),
    JSON_OBJECT('word','purple', 'x',0.643, 'y',0.5209,'width',0.0975,'height',0.0619),
    JSON_OBJECT('word','brown',  'x',0.6018,'y',0.6989,'width',0.0975,'height',0.0619),
    JSON_OBJECT('word','blue',   'x',0.7155,'y',0.7364,'width',0.0975,'height',0.0619)
  )
),
 'Drag Drop: Toys', @part_toys_1);

USE `enjoy_learning_db`;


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
  'title', 'Possessives: my/your, ''s & Whose',
  'blocks', JSON_ARRAY(
    JSON_OBJECT('order', 1,  'type', 'TEXT_SPEECH', 'text', 'Let''s learn grammar!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let''s+learn+grammar!&type=2'),
    JSON_OBJECT('order', 2,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/grammar_part1_1.webp'),
    JSON_OBJECT('order', 3,  'type', 'EXPLANATION', 'text', 'Mr Cat has an orange ball. -> He says: "I like my orange ball."'),
    JSON_OBJECT('order', 4,  'type', 'EXPLANATION', 'text', 'We use "my/your/our/their/his/her" for things belong to "I/you/we/they/he/she"'),
    JSON_OBJECT('order', 5,  'type', 'TEXT_SPEECH', 'text', 'Quick check! Look and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Look+and+choose+the+correct+answer:&type=2'),
    JSON_OBJECT('order', 6,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/grammar_part1_2.webp'),
    JSON_OBJECT('order', 7,  'type', 'QUESTION',    'text', '[] robot is yellow.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=His+robot+is+yellow.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','His','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','Your','is_correct',FALSE))),
    JSON_OBJECT('order', 8,  'type', 'TEXT_SPEECH', 'text', 'Next, how to use ''s!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Next,+how+to+use+''s!&type=2'),
    JSON_OBJECT('order', 9,  'type', 'EXPLANATION', 'text', 'We use name''s + noun to show who owns something.'),
    JSON_OBJECT('order', 10, 'type', 'EXPLANATION', 'text', 'If there are two people, we use ''s behind the name of the second person.'),
    JSON_OBJECT('order', 11, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/grammar_part1_3.webp'),
    JSON_OBJECT('order', 12, 'type', 'EXPLANATION', 'text', 'Mrs Cat has a red kite. -> We say "It''s Mrs Cat''s kite". Cato and Cati have a house -> We say "It''s Cato and Cati''s house."'),
    JSON_OBJECT('order', 13, 'type', 'TEXT_SPEECH', 'text', 'Quick check! Look and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Look+and+choose+the+correct+answer:&type=2'),
    JSON_OBJECT('order', 14, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/grammar_part1_4.webp'),
    JSON_OBJECT('order', 15, 'type', 'QUESTION',    'text', 'It''s [] ball. His ball is nice.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=It''s+Mr+Cat''s+ball.+His+ball+is+nice.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Mr Cat''s','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','Mrs Cat''s','is_correct',FALSE))),
    JSON_OBJECT('order', 16, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/grammar_part1_5.webp'),
    JSON_OBJECT('order', 17, 'type', 'QUESTION',    'text', '[] house is yellow.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Cato+and+Cati''s+house+is+yellow.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Cato and Cati''s','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','Cato''s and Cati''s','is_correct',FALSE))),
    JSON_OBJECT('order', 18, 'type', 'TEXT_SPEECH', 'text', 'So, how to ask about possession?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=So,+how+to+ask+about+possession?&type=2'),
    JSON_OBJECT('order', 19, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/grammar_part1_6.webp'),
    JSON_OBJECT('order', 20, 'type', 'EXPLANATION', 'text', 'We use "Whose" to ask who has something.'),
    JSON_OBJECT('order', 21, 'type', 'EXPLANATION', 'text', 'We see a yellow house and we don''t know who has it. -> We say "Whose house is this?" -> "It''s Cato and Cati''s house."'),
    JSON_OBJECT('order', 22, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/grammar_part1_7.webp'),
    JSON_OBJECT('order', 23, 'type', 'QUESTION',    'text', '[] doll is this? - It''s Cati''s doll.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Whose+doll+is+this?+-+It''s+Cati''s+doll.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Whose','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','Who','is_correct',FALSE)))
  )
),
 'Possessives: my/your, ''s & Whose', @part_toys_1);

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
  'title', 'Fill in Blank: Possessives',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'I like [] ball.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/fill_in_blank_part1_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+my+ball.&type=2',
      'answer', 'my',
      'distractors', JSON_ARRAY('your', 'his')
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', '[] ball is this? - It''s Mr Cat''s ball.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/fill_in_blank_part1_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Whose+ball+is+this%3F+-+It%27s+Mr+Cat%27s+ball.&type=2',
      'answer', 'Whose',
      'distractors', JSON_ARRAY('Who', 'What')
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Whose kite [] this? - It''s Mrs Cat''s kite.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/fill_in_blank_part1_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Whose+kite+is+this%3F+-+It%27s+Mrs+Cat%27s+kite.&type=2',
      'answer', 'is',
      'distractors', JSON_ARRAY('am', 'are')
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', '[] kite is red.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/fill_in_blank_part1_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Her+kite+is+red.&type=2',
      'answer', 'Her',
      'distractors', JSON_ARRAY('His', 'Their')
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'It''s [] robot.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/fill_in_blank_part1_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+his+robot.&type=2',
      'answer', 'his',
      'distractors', JSON_ARRAY('her', 'our')
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'It''s [] doll.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/fill_in_blank_part1_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+Cati%27s+doll.&type=2',
      'answer', 'Cati''s',
      'distractors', JSON_ARRAY('Cato''s', 'Mrs Cat''s')
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'It''s [] house.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/fill_in_blank_part1_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+Cato+and+Cati%27s+house.&type=2',
      'answer', 'Cato and Cati''s',
      'distractors', JSON_ARRAY('Toy Monster''s', 'Mrs Cat''s')
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'They like [] toys.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/fill_in_blank_part1_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+like+their+toys.&type=2',
      'answer', 'their',
      'distractors', JSON_ARRAY('his', 'her')
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', '[] toys are yellow.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/fill_in_blank_part1_9.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Cato+and+Cati%27s+toys+are+yellow.&type=2',
      'answer', 'Cato and Cati''s',
      'distractors', JSON_ARRAY('Mrs Cat''s', 'Toy Monster''s')
    )
  )
),
 'Fill in Blank: Possessives', @part_toys_1);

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
  'title', 'Re-order Sentence: Toys & Possessives',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'I like my ball.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/re_order_part1_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+my+ball.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'Whose ball is this? - It''s Mr Cat''s ball.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/re_order_part1_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Whose+ball+is+this%3F+-+It%27s+Mr+Cat%27s+ball.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Whose kite is this? - It''s Mrs Cat''s kite.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/re_order_part1_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Whose+kite+is+this%3F+-+It%27s+Mrs+Cat%27s+kite.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Her kite is red.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/re_order_part1_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Her+kite+is+red.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'It''s his robot.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/re_order_part1_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+his+robot.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'It''s Cati''s doll.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/re_order_part1_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+Cati%27s+doll.&type=2'
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'It''s Cato and Cati''s house.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/re_order_part1_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+Cato+and+Cati%27s+house.&type=2'
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'They like their toys.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/re_order_part1_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+like+their+toys.&type=2'
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', 'Cato and Cati''s toys are yellow',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/re_order_part1_9.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Cato+and+Cati%27s+toys+are+yellow&type=2'
    )
  )
),
 'Re-order Sentence: Toys & Possessives', @part_toys_1);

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
  'title', 'Speaking Sentence: Toys',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'Whose bike is this?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/speaking_part1_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Whose+bike+is+this%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'It''s Andy''s bike.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/speaking_part1_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+Andy%27s+bike.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Whose doll is this?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/speaking_part1_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Whose+doll+is+this%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'It''s Sue''s doll.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/speaking_part1_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+Sue%27s+doll.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'It''s Dino and Andy''s ball.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/speaking_part1_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+Dino+and+Andy%27s+ball.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'My favourite toy is my plane.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/speaking_part1_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=My+favourite+toy+is+my+plane.&type=2'
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'His favourite toy is his robot.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/speaking_part1_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=His+favourite+toy+is+his+robot.&type=2'
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'Cassie''s favourite toy is her doll.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/speaking_part1_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Cassie%27s+favourite+toy+is+her+doll.&type=2'
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', 'Our favourite toy is our ball.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/speaking_part1_9.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Our+favourite+toy+is+our+ball.&type=2'
    ),
    JSON_OBJECT(
      'order', 10,
      'sentence', 'Their favourite toy is their bike.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/speaking_part1_10.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Their+favourite+toy+is+their+bike.&type=2'
    )
  )
),
 'Speaking Sentence: Toys', @part_toys_1);

-- ============================================================
-- SESSION 10: CONVERSATION  (order_index = 10)
--   Mỗi item có 1 distractor (array 1 phần tử)
-- ============================================================
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 NULL, 'CONVERSATION', 10,
 JSON_OBJECT(
  'title', 'Conversation: Possessives',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'question', JSON_OBJECT('type', 'question', 'text', 'Whose plane is this?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Whose+plane+is+this%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'It''s my plane.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+my+plane.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'It''s my kite.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+my+kite.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 2,
      'question', JSON_OBJECT('type', 'question', 'text', 'Whose bike is this?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Whose+bike+is+this%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'It''s Mr Cat''s bike.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+Mr+Cat%27s+bike.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Mr Cat''s bike is small.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Mr+Cat%27s+bike+is+small.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 3,
      'question', JSON_OBJECT('type', 'question', 'text', 'Whose robot is this?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Whose+robot+is+this%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'It''s our robot.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+our+robot.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Your robot is big.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Your+robot+is+big.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 4,
      'question', JSON_OBJECT('type', 'question', 'text', 'Whose doll is this?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Whose+doll+is+this%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'It''s Cati''s doll.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+Cati%27s+doll.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Their doll is red.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Their+doll+is+red.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 5,
      'question', JSON_OBJECT('type', 'question', 'text', 'Whose toy is this?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Whose+toy+is+this%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'It''s Cato''s toy.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+Cato%27s+toy.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Cato''s toy is his favorite toy.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Cato%27s+toy+is+his+favorite+toy.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 6,
      'question', JSON_OBJECT('type', 'question', 'text', 'Whose ball is this?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Whose+ball+is+this%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'It''s my ball.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+my+ball.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Blue is my favorite color.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Blue+is+my+favorite+color.&type=2', 'is_correct', FALSE)
      )
    )
  )
),
 'Conversation: Possessives', @part_toys_1);