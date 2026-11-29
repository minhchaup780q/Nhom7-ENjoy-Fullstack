-- ============================================================
-- SAMPLE DATA FOR enjoy_learning_db
-- Topic: Body (tạo mới)
-- 1 part duy nhất: Body
-- 14 vocab + session 1..4
--   FLASHCARD, MATCH_WORD, SPEAKING, RE_ORDER (không có session 5)
-- Áp dụng AUTO_INCREMENT + LAST_INSERT_ID(), không gán ID cố định
-- ============================================================

USE `enjoy_learning_db`;

-- ------------------------------------------------------------
-- 0. LẤY LẠI level_id PRE_A1 (level đã tồn tại)
-- ------------------------------------------------------------
SET @level_pre_a1 := (
  SELECT id FROM levels WHERE code = 'PRE_A1' LIMIT 1
);

-- Kiểm tra: phải ra số, không NULL
SELECT @level_pre_a1 AS level_pre_a1_id;

-- ------------------------------------------------------------
-- 1. TOPIC: Body (tạo mới)
-- ------------------------------------------------------------
INSERT INTO `topics`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `description`, `order_index`, `thumbnail_url`, `title`, `level_id`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'Body parts', 5,
 'https://example.com/placeholder-body-thumbnail.webp',
 'Body', @level_pre_a1);

SET @topic_body := LAST_INSERT_ID();

-- Kiểm tra
SELECT @topic_body AS topic_body_id;

-- ------------------------------------------------------------
-- 2. PART: Body (part duy nhất)
-- ------------------------------------------------------------
INSERT INTO `parts`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `title`, `topic_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1, 'Body', @topic_body);

SET @part_body := LAST_INSERT_ID();

-- Kiểm tra
SELECT @part_body AS part_body_id;

-- ------------------------------------------------------------
-- 3. VOCABULARIES (14 từ)
-- ------------------------------------------------------------

-- head
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=head&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/head.webp',
 'đầu', 'head');
SET @v_head := LAST_INSERT_ID();

-- nose
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=nose&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/nose.webp',
 'mũi', 'nose');
SET @v_nose := LAST_INSERT_ID();

-- arm
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=arm&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/arm.webp',
 'cánh tay', 'arm');
SET @v_arm := LAST_INSERT_ID();

-- ear
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=ear&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/ear.webp',
 'tai', 'ear');
SET @v_ear := LAST_INSERT_ID();

-- hand
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=hand&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/hand.webp',
 'bàn tay', 'hand');
SET @v_hand := LAST_INSERT_ID();

-- foot
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=foot&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/foot.webp',
 '1 bàn chân', 'foot');
SET @v_foot := LAST_INSERT_ID();

-- feet
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=feet&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/feet.webp',
 '2 bàn chân', 'feet');
SET @v_feet := LAST_INSERT_ID();

-- body
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=body&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/body.webp',
 'cơ thể', 'body');
SET @v_body := LAST_INSERT_ID();

-- hair
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=hair&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/hair.webp',
 'tóc', 'hair');
SET @v_hair := LAST_INSERT_ID();

-- leg
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=leg&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/leg.webp',
 'chân', 'leg');
SET @v_leg := LAST_INSERT_ID();

-- eye
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=eye&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/eye.webp',
 'mắt', 'eye');
SET @v_eye := LAST_INSERT_ID();

-- mouth
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=mouth&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/mouth.webp',
 'miệng', 'mouth');
SET @v_mouth := LAST_INSERT_ID();

-- face
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=face&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/face.webp',
 'khuôn mặt', 'face');
SET @v_face := LAST_INSERT_ID();

-- tail
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=tail&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/tail.webp',
 'đuôi', 'tail');
SET @v_tail := LAST_INSERT_ID();

-- ------------------------------------------------------------
-- 4. PART_VOCABULARIES (nối part Body với 14 vocab)
-- ------------------------------------------------------------
INSERT INTO `part_vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `part_id`, `vocabulary_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1,  @part_body, @v_head),
(NOW(), 1, 0, NOW(), 1, 2,  @part_body, @v_nose),
(NOW(), 1, 0, NOW(), 1, 3,  @part_body, @v_arm),
(NOW(), 1, 0, NOW(), 1, 4,  @part_body, @v_ear),
(NOW(), 1, 0, NOW(), 1, 5,  @part_body, @v_hand),
(NOW(), 1, 0, NOW(), 1, 6,  @part_body, @v_foot),
(NOW(), 1, 0, NOW(), 1, 7,  @part_body, @v_feet),
(NOW(), 1, 0, NOW(), 1, 8,  @part_body, @v_body),
(NOW(), 1, 0, NOW(), 1, 9,  @part_body, @v_hair),
(NOW(), 1, 0, NOW(), 1, 10, @part_body, @v_leg),
(NOW(), 1, 0, NOW(), 1, 11, @part_body, @v_eye),
(NOW(), 1, 0, NOW(), 1, 12, @part_body, @v_mouth),
(NOW(), 1, 0, NOW(), 1, 13, @part_body, @v_face),
(NOW(), 1, 0, NOW(), 1, 14, @part_body, @v_tail);

-- ------------------------------------------------------------
-- 5. SESSIONS (4 vòng, payload NULL)
-- ------------------------------------------------------------

-- Vòng 1: FLASHCARD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Flashcard body vocabulary', 'FLASHCARD', 1, NULL,
 'Flashcard: Body', @part_body);

-- Vòng 2: MATCH_WORD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Match word body vocabulary', 'MATCH_WORD', 2, NULL,
 'Match Word: Body', @part_body);

-- Vòng 3: SPEAKING
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Speaking body vocabulary', 'SPEAKING', 3, NULL,
 'Speaking: Body', @part_body);

-- Vòng 4: RE_ORDER
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Re-order body vocabulary', 'RE_ORDER', 4, NULL,
 'Re-order: Body', @part_body);


USE `enjoy_learning_db`;

-- @part_body đã được set ở script tạo part trước đó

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
  'title', 'Grammar: Have Got',
  'blocks', JSON_ARRAY(
    JSON_OBJECT('order', 1,  'type', 'TEXT_SPEECH', 'text', 'We use ''have got'' to talk about possessions (things we own), relationships, body parts, etc.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=We+use+have+got+to+talk+about+possessions+things+we+own,+relationships,+body+parts,+etc.&type=2'),
    JSON_OBJECT('order', 2,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/grammar_1.webp'),
    JSON_OBJECT('order', 3,  'type', 'EXPLANATION', 'text', 'In this picture, the boy''s hair is brown, so the boy says: "I''ve got brown hair. I haven''t got black hair"'),
    JSON_OBJECT('order', 4,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/grammar_2.webp'),
    JSON_OBJECT('order', 5,  'type', 'EXPLANATION', 'text', 'In this picture, the girl''s hair is purple. When being asked "Have you got purple hair?", she answers: Yes, I have.'),
    JSON_OBJECT('order', 6,  'type', 'EXPLANATION', 'text', 'However, when she is asked "Have you got red hair?", she answers: No, I haven''t.'),
    JSON_OBJECT('order', 7,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/grammar_3.webp'),
    JSON_OBJECT('order', 8,  'type', 'EXPLANATION', 'text', 'In this picture, their eyes are blue, so we say: "They have got blue eyes. They haven''t got green eyes"'),
    JSON_OBJECT('order', 9,  'type', 'TEXT_SPEECH', 'text', 'Choose the correct answer.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Choose+the+correct+answer.&type=2'),
    JSON_OBJECT('order', 10, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/grammar_4.webp'),
    JSON_OBJECT('order', 11, 'type', 'QUESTION',    'text', 'I [] brown hair.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I''ve+got+brown+hair.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','''ve got','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','''s got','is_correct',FALSE))),
    JSON_OBJECT('order', 12, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/grammar_5.webp'),
    JSON_OBJECT('order', 13, 'type', 'QUESTION',    'text', 'They [] green eyes.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+haven''t+got+green+eyes.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','haven''t got','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','has got','is_correct',FALSE)))
  )
),
 'Grammar: Have Got', @part_body);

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
  'title', 'Fill in Blank: Have Got',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'Have you got brown []? - Yes, I have.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_hair_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+you+got+brown+hair%3F+-+Yes%2C+I+have.&type=2',
      'answer', 'hair',
      'distractors', JSON_ARRAY('ears', 'eyes')
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'He''s got blue eyes. He [] got brown eyes.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_hasnt.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=He%27s+got+blue+eyes.+He+hasn%27t+got+brown+eyes.&type=2',
      'answer', 'hasn''t',
      'distractors', JSON_ARRAY('has', 'not')
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'She''s got yellow []. She hasn''t got black hair.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_hair_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She%27s+got+yellow+hair.+She+hasn%27t+got+black+hair.&type=2',
      'answer', 'hair',
      'distractors', JSON_ARRAY('body', 'ears')
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'They''ve got [] hair.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_black.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They%27ve+got+black+hair.&type=2',
      'answer', 'black',
      'distractors', JSON_ARRAY('green', 'blue')
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'They [] got red tails.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_havent.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+haven%27t+got+red+tails.&type=2',
      'answer', 'haven''t',
      'distractors', JSON_ARRAY('have', 'has')
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', '[] they got blue hands? - No, they haven''t.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_have.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+they+got+blue+hands%3F+-+No%2C+they+haven%27t.&type=2',
      'answer', 'Have',
      'distractors', JSON_ARRAY('Has', 'Do')
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'Have they got [] eyes? Yes, they have.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_blue.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+they+got+blue+eyes%3F+Yes%2C+they+have.&type=2',
      'answer', 'blue',
      'distractors', JSON_ARRAY('black', 'brown')
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'Have you got red []? - Yes, I have.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_eyes.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+you+got+red+eyes%3F+-+Yes%2C+I+have.&type=2',
      'answer', 'eyes',
      'distractors', JSON_ARRAY('hair', 'body')
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', '[] haven''t got blue hair.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_they.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+haven%27t+got+blue+hair.&type=2',
      'answer', 'They',
      'distractors', JSON_ARRAY('She', 'He')
    ),
    JSON_OBJECT(
      'order', 10,
      'sentence', 'Jennie [] black hands.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_hasnt_got.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Jennie+hasn%27t+got+black+hands.&type=2',
      'answer', 'hasn''t got',
      'distractors', JSON_ARRAY('have', 'has got')
    ),
    JSON_OBJECT(
      'order', 11,
      'sentence', 'They have got yellow [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_tails.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+have+got+yellow+tails.&type=2',
      'answer', 'tails',
      'distractors', JSON_ARRAY('tales', 'nails')
    )
  )
),
 'Fill in Blank: Have Got', @part_body);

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
  'title', 'Re-order Sentence: Have Got',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'Have you got brown hair? - Yes, I have.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_hair_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+you+got+brown+hair%3F+-+Yes%2C+I+have.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'He''s got blue eyes. He hasn''t got brown eyes.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_hasnt.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=He%27s+got+blue+eyes.+He+hasn%27t+got+brown+eyes.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'She''s got yellow hair. She hasn''t got black hair.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_hair_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She%27s+got+yellow+hair.+She+hasn%27t+got+black+hair.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'They''ve got black hair.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_black.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They%27ve+got+black+hair.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'They haven''t got red tails.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_havent.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+haven%27t+got+red+tails.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Have they got blue hands? - No, they haven''t.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_have.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+they+got+blue+hands%3F+-+No%2C+they+haven%27t.&type=2'
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'Have they got blue eyes? Yes, they have.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_blue.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+they+got+blue+eyes%3F+Yes%2C+they+have.&type=2'
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'Have you got red eyes? - Yes, I have.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_eyes.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+you+got+red+eyes%3F+-+Yes%2C+I+have.&type=2'
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', 'They haven''t got blue hair.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_they.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+haven%27t+got+blue+hair.&type=2'
    ),
    JSON_OBJECT(
      'order', 10,
      'sentence', 'Jennie hasn''t got black hands.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_hasnt_got.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Jennie+hasn%27t+got+black+hands.&type=2'
    ),
    JSON_OBJECT(
      'order', 11,
      'sentence', 'They have got yellow tails.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/fill_in_blank_tails.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+have+got+yellow+tails.&type=2'
    )
  )
),
 'Re-order Sentence: Have Got', @part_body);

-- ============================================================
-- SESSION 9: SPEAKING_SENTENCE  (order_index = 9)
--   Ảnh: Body/speaking_<sentence_with_underscores>.webp
-- ============================================================
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 NULL, 'SPEAKING_SENTENCE', 9,
 JSON_OBJECT(
  'title', 'Speaking Sentence: Have Got',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'They have got black hair.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/speaking_They_have_got_black_hair.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+have+got+black+hair.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'Have you got yellow hair?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/speaking_Have_you_got_yellow_hair.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+you+got+yellow+hair%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'She''s got blue eyes.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/speaking_Shes_got_blue_eyes.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She%27s+got+blue+eyes.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Have they got grey hair?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/speaking_Have_they_got_grey_hair.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+they+got+grey+hair%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'They''ve got black tails.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/speaking_Theyve_got_black_tails.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They%27ve+got+black+tails.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Has he got green hair? - No, he hasn''t.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Body/speaking_Has_he_got_green_hair_No_he_hasnt.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Has+he+got+green+hair%3F+-+No%2C+he+hasn%27t.&type=2'
    )
  )
),
 'Speaking Sentence: Have Got', @part_body);

-- ============================================================
-- SESSION 10: CONVERSATION  (order_index = 10)
--   Giữ nguyên field question/answer/distractor theo đúng data
--   (ngữ nghĩa: chọn câu HỎI đúng trong 3 lựa chọn)
-- ============================================================
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 NULL, 'CONVERSATION', 10,
 JSON_OBJECT(
  'title', 'Conversation: Have Got',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'question', JSON_OBJECT('type', 'question', 'text', 'Have they got brown legs?', 'audio_url', 'https://statics.flyer.vn/audio/037510aa6b8546f7b0142f9a8b550e10'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, they have.',           'audio_url', 'https://statics.flyer.vn/audio/243267c630ff4521ba38748003e33086', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, they haven''t.', 'audio_url', 'https://statics.flyer.vn/audio/e9de95bf56be440f82e79125bd92ce78', 'is_correct', FALSE),
        JSON_OBJECT('type', 'distractor', 'text', 'No, they hasn''t.',   'audio_url', 'https://statics.flyer.vn/audio/7de3173168a14e058ddb046d5c968c2f', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 2,
      'question', JSON_OBJECT('type', 'question', 'text', 'Has he got blue eyes?', 'audio_url', 'https://statics.flyer.vn/audio/6a9471695e7140358defaeb97bb42808'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, he has.',          'audio_url', 'https://statics.flyer.vn/audio/51cb078c539f4e0d82caa9a39aabd601', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, he haven''t got.',   'audio_url', 'https://statics.flyer.vn/audio/f583a4d308844835aeec03fe99b43799', 'is_correct', FALSE),
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, he is my father.',  'audio_url', 'https://statics.flyer.vn/audio/a8d2b7c4a1ed455baa97fb13d51d7bb4', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 3,
      'question', JSON_OBJECT('type', 'question', 'text', 'Have you got red hair?', 'audio_url', 'https://statics.flyer.vn/audio/c7336ab27cd345e3bfa726e5bb232be2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'No, I haven''t.',        'audio_url', 'https://statics.flyer.vn/audio/576c240fa0a54ab18fdf9ed1c9730c0a', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, I have got 2 sisters.', 'audio_url', 'https://statics.flyer.vn/audio/81ccf3bbe2964bb18bc035fb3c657794', 'is_correct', FALSE),
        JSON_OBJECT('type', 'distractor', 'text', 'I haven''t got a red pen.',   'audio_url', 'https://statics.flyer.vn/audio/18b85fcb934d42c3a4fdd2ed2c78f616', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 4,
      'question', JSON_OBJECT('type', 'question', 'text', 'Have they got black feet?', 'audio_url', 'https://statics.flyer.vn/audio/e2a3d203c05144ca99b5a5cba9b932b6'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'No, they haven''t.',        'audio_url', 'https://statics.flyer.vn/audio/35bd204accb14ad79a9e128a56670307', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, they have a black pencil case.', 'audio_url', 'https://statics.flyer.vn/audio/692ab74d0cf246a7bf7f331f79fe2b07', 'is_correct', FALSE),
        JSON_OBJECT('type', 'distractor', 'text', 'No, I haven''t.',                     'audio_url', 'https://statics.flyer.vn/audio/18056b911f7f43efaf2617594c62bfc1', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 5,
      'question', JSON_OBJECT('type', 'question', 'text', 'No, she hasn''t.',          'audio_url', 'https://statics.flyer.vn/audio/24ebaf2783664ab9862c6baa3c1ee108'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Has she got a green nose?', 'audio_url', 'https://statics.flyer.vn/audio/0ee485a7d65b4c6a92c0adb8aa0154f1', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Who is she?',            'audio_url', 'https://statics.flyer.vn/audio/30282f6361ca44bfb13cd6cd811a0965', 'is_correct', FALSE),
        JSON_OBJECT('type', 'distractor', 'text', 'Have you got a sister?', 'audio_url', 'https://statics.flyer.vn/audio/c1f6f42e93ed4e98aff8f625e7cd1e28', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 6,
      'question', JSON_OBJECT('type', 'question', 'text', 'Yes, I have.',              'audio_url', 'https://statics.flyer.vn/audio/680ce02433a9474e8ffa9ddeb060c32d'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Have you got brown hands?', 'audio_url', 'https://statics.flyer.vn/audio/1e067f790cf14c94bac5271d52fc96de', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Has she got a sister?',    'audio_url', 'https://statics.flyer.vn/audio/68b4f07c5b414e02aa3d14e991f0fb21', 'is_correct', FALSE),
        JSON_OBJECT('type', 'distractor', 'text', 'Is she your grandmother?', 'audio_url', 'https://statics.flyer.vn/audio/ee82833533b5479596695c0e1a5b84fe', 'is_correct', FALSE)
      )
    )
)
),
 'Conversation: Have Got', @part_body);