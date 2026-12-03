-- ============================================================
-- SAMPLE DATA FOR enjoy_learning_db
-- Topic: Clothes (tạo mới)
-- 1 part duy nhất: Clothes
-- 12 vocab + session 1..5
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
-- 1. TOPIC: Clothes (tạo mới)
-- ------------------------------------------------------------
INSERT INTO `topics`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `description`, `order_index`, `thumbnail_url`, `title`, `level_id`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'Clothes', 13,
 'https://example.com/placeholder-clothes-thumbnail.webp',
 'Clothes', @level_pre_a1);

SET @topic_clothes := LAST_INSERT_ID();

SELECT @topic_clothes AS topic_clothes_id;

-- ------------------------------------------------------------
-- 2. PART: Clothes
-- ------------------------------------------------------------
INSERT INTO `parts`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `title`, `topic_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1, 'Clothes', @topic_clothes);

SET @part_clothes := LAST_INSERT_ID();

SELECT @part_clothes AS part_clothes_id;

-- ------------------------------------------------------------
-- 3. VOCABULARIES (12 từ)
-- ------------------------------------------------------------

-- boots
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=boots&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/boots.webp',
 'đôi bốt', 'boots');
SET @v_boots := LAST_INSERT_ID();

-- cap
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=cap&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/cap.webp',
 'mũ lưỡi trai', 'cap');
SET @v_cap := LAST_INSERT_ID();

-- dress
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=dress&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/dress.webp',
 'đầm', 'dress');
SET @v_dress := LAST_INSERT_ID();

-- hat
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=hat&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/hat.webp',
 'cái mũ', 'hat');
SET @v_hat := LAST_INSERT_ID();

-- jacket
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=jacket&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/jacket.webp',
 'áo khoác', 'jacket');
SET @v_jacket := LAST_INSERT_ID();

-- jeans
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=jeans&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/jeans.webp',
 'quần jeans', 'jeans');
SET @v_jeans := LAST_INSERT_ID();

-- shirt
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=shirt&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/shirt.webp',
 'áo sơ mi', 'shirt');
SET @v_shirt := LAST_INSERT_ID();

-- shoes
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=shoes&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/shoes.webp',
 'đôi giày', 'shoes');
SET @v_shoes := LAST_INSERT_ID();

-- shorts
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=shorts&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/shorts.webp',
 'quần đùi', 'shorts');
SET @v_shorts := LAST_INSERT_ID();

-- skirt
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=skirt&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/skirt.webp',
 'chân váy', 'skirt');
SET @v_skirt := LAST_INSERT_ID();

-- trousers
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=trousers&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/trousers.webp',
 'quần dài', 'trousers');
SET @v_trousers := LAST_INSERT_ID();

-- T-shirt
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=T-shirt&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/T-shirt.webp',
 'áo thun', 'T-shirt');
SET @v_tshirt := LAST_INSERT_ID();

-- ------------------------------------------------------------
-- 4. PART_VOCABULARIES (nối part Clothes với 12 vocab)
-- ------------------------------------------------------------
INSERT INTO `part_vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `part_id`, `vocabulary_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1,  @part_clothes, @v_boots),
(NOW(), 1, 0, NOW(), 1, 2,  @part_clothes, @v_cap),
(NOW(), 1, 0, NOW(), 1, 3,  @part_clothes, @v_dress),
(NOW(), 1, 0, NOW(), 1, 4,  @part_clothes, @v_hat),
(NOW(), 1, 0, NOW(), 1, 5,  @part_clothes, @v_jacket),
(NOW(), 1, 0, NOW(), 1, 6,  @part_clothes, @v_jeans),
(NOW(), 1, 0, NOW(), 1, 7,  @part_clothes, @v_shirt),
(NOW(), 1, 0, NOW(), 1, 8,  @part_clothes, @v_shoes),
(NOW(), 1, 0, NOW(), 1, 9,  @part_clothes, @v_shorts),
(NOW(), 1, 0, NOW(), 1, 10, @part_clothes, @v_skirt),
(NOW(), 1, 0, NOW(), 1, 11, @part_clothes, @v_trousers),
(NOW(), 1, 0, NOW(), 1, 12, @part_clothes, @v_tshirt);

-- ------------------------------------------------------------
-- 5. SESSIONS (5 vòng)
-- ------------------------------------------------------------

-- Vòng 1: FLASHCARD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Flashcard clothes vocabulary', 'FLASHCARD', 1, NULL,
 'Flashcard: Clothes', @part_clothes);

-- Vòng 2: MATCH_WORD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Match word clothes vocabulary', 'MATCH_WORD', 2, NULL,
 'Match Word: Clothes', @part_clothes);

-- Vòng 3: SPEAKING
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Speaking clothes vocabulary', 'SPEAKING', 3, NULL,
 'Speaking: Clothes', @part_clothes);

-- Vòng 4: RE_ORDER
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Re-order clothes vocabulary', 'RE_ORDER', 4, NULL,
 'Re-order: Clothes', @part_clothes);

-- Vòng 5: DRAG_DROP
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Drag drop clothes vocabulary', 'DRAG_DROP', 5,
 JSON_OBJECT(
  'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/drag_drop_clothes.webp',
  'audio_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/drag_drop_clothes.mp3',
  'coordinates', JSON_ARRAY(
    JSON_OBJECT('word','hat',     'x',0.2255,'y',0.0795,'width',0.1388,'height',0.08),
    JSON_OBJECT('word','shoes',   'x',0.3717,'y',0.9124,'width',0.1388,'height',0.08),
    JSON_OBJECT('word','boots',   'x',0.5192,'y',0.7702,'width',0.1388,'height',0.08),
    JSON_OBJECT('word','dress',   'x',0.6942,'y',0.5348,'width',0.1388,'height',0.08),
    JSON_OBJECT('word','T-shirt', 'x',0.5592,'y',0.3993,'width',0.1388,'height',0.08),
    JSON_OBJECT('word','cap',     'x',0.3767,'y',0.1883,'width',0.1388,'height',0.08)
  )
),
 'Drag Drop: Clothes', @part_clothes);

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
  'title', 'Grammar: Present Continuous & Clothes',
  'blocks', JSON_ARRAY(
    JSON_OBJECT('order', 1,  'type', 'TEXT_SPEECH', 'text', 'Let''s learn grammar!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let''s+learn+grammar!&type=2'),
    JSON_OBJECT('order', 2,  'type', 'EXPLANATION', 'text', 'We use "be + wearing" to talk about the clothes someone is wearing now.'),
    JSON_OBJECT('order', 3,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/grammar_1.webp'),
    JSON_OBJECT('order', 4,  'type', 'TEXT_SPEECH', 'text', 'Quick check! Look and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Look+and+choose+the+correct+answer:&type=2'),
    JSON_OBJECT('order', 5,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/grammar_2.webp'),
    JSON_OBJECT('order', 6,  'type', 'QUESTION',    'text', 'What [] you wearing? - I''m wearing a blue jacket.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+are+you+wearing?+-+I%27m+wearing+a+blue+jacket.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','are','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','is','is_correct',FALSE))),
    JSON_OBJECT('order', 7,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/grammar_3.webp'),
    JSON_OBJECT('order', 8,  'type', 'QUESTION',    'text', 'What [] he wearing? - He''s wearing shorts!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+is+he+wearing?+-+He%27s+wearing+shorts!&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','is','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','are','is_correct',FALSE))),
    JSON_OBJECT('order', 9,  'type', 'TEXT_SPEECH', 'text', 'Next, Yes / No Questions!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Next,+Yes+No+Questions!&type=2'),
    JSON_OBJECT('order', 10, 'type', 'EXPLANATION', 'text', 'We use "Am / Is / Are + subject + wearing...?" to ask about someone''s clothes.'),
    JSON_OBJECT('order', 11, 'type', 'EXPLANATION', 'text', 'For the second person - "you"'),
    JSON_OBJECT('order', 12, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/grammar_4.webp'),
    JSON_OBJECT('order', 13, 'type', 'EXPLANATION', 'text', 'For the singular third person - "he/she"'),
    JSON_OBJECT('order', 14, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/grammar_5.webp'),
    JSON_OBJECT('order', 15, 'type', 'EXPLANATION', 'text', 'For the plural third person - "they"'),
    JSON_OBJECT('order', 16, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/grammar_6.webp'),
    JSON_OBJECT('order', 17, 'type', 'TEXT_SPEECH', 'text', 'Quick check! Look and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Look+and+choose+the+correct+answer:&type=2'),
    JSON_OBJECT('order', 18, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/grammar_7.webp'),
    JSON_OBJECT('order', 19, 'type', 'QUESTION',    'text', 'Are you [] a dress? - Yes, I am.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+you+wearing+a+dress?+-+Yes,+I+am.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','wearing','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','wear','is_correct',FALSE))),
    JSON_OBJECT('order', 20, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/grammar_8.webp'),
    JSON_OBJECT('order', 21, 'type', 'QUESTION',    'text', 'Are they wearing boots? - No, they [].', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+they+wearing+boots?+-+No,+they+aren%27t.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','aren''t','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','are','is_correct',FALSE)))
  )
),
 'Grammar: Present Continuous & Clothes', @part_clothes);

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
  'title', 'Fill in Blank: Present Continuous & Clothes',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'I [] wearing jeans.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/fill_in_blank_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+am+wearing+jeans.&type=2',
      'answer', 'am',
      'distractors', JSON_ARRAY('is', 'are')
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'I''m [] a blue jacket and black shoes.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/fill_in_blank_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I%27m+wearing+a+blue+jacket+and+black+shoes.&type=2',
      'answer', 'wearing',
      'distractors', JSON_ARRAY('wears', 'wore')
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'He [] wearing a red cap.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/fill_in_blank_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+is+wearing+a+red+cap.&type=2',
      'answer', 'is',
      'distractors', JSON_ARRAY('are', 'am')
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', '[] you wearing a dress? - Yes, I am.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/fill_in_blank_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+you+wearing+a+dress%3F+-+Yes%2C+I+am.&type=2',
      'answer', 'Are',
      'distractors', JSON_ARRAY('Is', 'Do')
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'She''s [] a dress.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/fill_in_blank_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She%27s+wearing+a+dress.&type=2',
      'answer', 'wearing',
      'distractors', JSON_ARRAY('wear', 'wears')
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', '[] they wearing shoes? - No, they aren''t.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/fill_in_blank_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+they+wearing+shoes%3F+-+No%2C+they+aren%27t.&type=2',
      'answer', 'Are',
      'distractors', JSON_ARRAY('Is', 'Do')
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', '[] he wearing shorts? - Yes, he is.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/fill_in_blank_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+he+wearing+shorts%3F+-+Yes%2C+he+is.&type=2',
      'answer', 'Is',
      'distractors', JSON_ARRAY('Are', 'Do')
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', '[] Summer wearing a dress? - Yes, she [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/fill_in_blank_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+Summer+wearing+a+dress%3F+-+Yes%2C+she+is.&type=2',
      'answer', JSON_ARRAY('Is', 'is'),
      'distractors', JSON_ARRAY('Are', 'are')
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', 'What [] you wearing? - I''m wearing a hat.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/fill_in_blank_9.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+are+you+wearing%3F+-+I%27m+wearing+a+hat.&type=2',
      'answer', 'are',
      'distractors', JSON_ARRAY('is', 'am')
    ),
    JSON_OBJECT(
      'order', 10,
      'sentence', 'What [] he wearing? - He''s wearing a shirt.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/fill_in_blank_10.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+is+he+wearing%3F+-+He%27s+wearing+a+shirt.&type=2',
      'answer', 'is',
      'distractors', JSON_ARRAY('are', 'am')
    )
  )
),
 'Fill in Blank: Present Continuous & Clothes', @part_clothes);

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
  'title', 'Re-order Sentence: Present Continuous & Clothes',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'I am wearing jeans.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/re_order_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+am+wearing+jeans.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'I''m wearing a blue jacket and black shoes.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/re_order_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I%27m+wearing+a+blue+jacket+and+black+shoes.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'He is wearing a red cap.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/re_order_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+is+wearing+a+red+cap.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Are you wearing a dress? - Yes, I am.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/re_order_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+you+wearing+a+dress%3F+-+Yes%2C+I+am.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'She''s wearing a dress.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/re_order_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She%27s+wearing+a+dress.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Are they wearing shoes? - No, they aren''t.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/re_order_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+they+wearing+shoes%3F+-+No%2C+they+aren%27t.&type=2'
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'Is he wearing shorts? - Yes, he is.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/re_order_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+he+wearing+shorts%3F+-+Yes%2C+he+is.&type=2'
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'Is Summer wearing a dress? - Yes, she is.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/re_order_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+Summer+wearing+a+dress%3F+-+Yes%2C+she+is.&type=2'
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', 'What are you wearing? - I''m wearing a hat.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/re_order_9.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+are+you+wearing%3F+-+I%27m+wearing+a+hat.&type=2'
    ),
    JSON_OBJECT(
      'order', 10,
      'sentence', 'What is he wearing? - He''s wearing a shirt.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/re_order_10.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+is+he+wearing%3F+-+He%27s+wearing+a+shirt.&type=2'
    )
  )
),
 'Re-order Sentence: Present Continuous & Clothes', @part_clothes);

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
  'title', 'Speaking Sentence: Clothes',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'He''s wearing a hat.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/speaking_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=He%27s+wearing+a+hat.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'Is Dino wearing trousers?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/speaking_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+Dino+wearing+trousers%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Cassie is wearing a purple dress.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/speaking_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Cassie+is+wearing+a+purple+dress.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Is he wearing a cap?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/speaking_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+he+wearing+a+cap%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Max is wearing a T-shirt.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/speaking_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Max+is+wearing+a+T-shirt.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'I''m wearing shorts.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/speaking_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I%27m+wearing+shorts.&type=2'
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'Bin''s wearing a jacket.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/speaking_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Bin%27s+wearing+a+jacket.&type=2'
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'The skirt is nice!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/speaking_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=The+skirt+is+nice%21&type=2'
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', 'I love her shirt!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/speaking_9.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+love+her+shirt%21&type=2'
    ),
    JSON_OBJECT(
      'order', 10,
      'sentence', 'She''s wearing jeans.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/speaking_10.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She%27s+wearing+jeans.&type=2'
    ),
    JSON_OBJECT(
      'order', 11,
      'sentence', 'Are they wearing shoes?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/speaking_11.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+they+wearing+shoes%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 12,
      'sentence', 'The boots are nice.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Clothes/speaking_12.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=The+boots+are+nice.&type=2'
    )
  )
),
 'Speaking Sentence: Clothes', @part_clothes);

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
  'title', 'Conversation: Clothes',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'question', JSON_OBJECT('type', 'question', 'text', 'What are you wearing?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+are+you+wearing%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'I''m wearing a blue jacket.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I%27m+wearing+a+blue+jacket.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'I''m washing my jacket.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I%27m+washing+my+jacket.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 2,
      'question', JSON_OBJECT('type', 'question', 'text', 'What is he wearing?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+is+he+wearing%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'He''s wearing shorts.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=He%27s+wearing+shorts.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'He has shorts.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+has+shorts.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 3,
      'question', JSON_OBJECT('type', 'question', 'text', 'What is she wearing?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+is+she+wearing%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'She''s wearing a dress.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=She%27s+wearing+a+dress.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'She wears a dress.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+wears+a+dress.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 4,
      'question', JSON_OBJECT('type', 'question', 'text', 'Is he wearing a cap?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+he+wearing+a+cap%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, he is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+he+is.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, she isn''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+she+isn%27t.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 5,
      'question', JSON_OBJECT('type', 'question', 'text', 'Is she wearing a dress?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+she+wearing+a+dress%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, she is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+she+is.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, they are.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+they+are.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 6,
      'question', JSON_OBJECT('type', 'question', 'text', 'Are they wearing boots?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+they+wearing+boots%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'No, they aren''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+they+aren%27t.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, he isn''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+he+isn%27t.&type=2', 'is_correct', FALSE)
      )
    )
  )
),
 'Conversation: Clothes', @part_clothes);