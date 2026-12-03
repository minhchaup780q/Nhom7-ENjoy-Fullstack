-- ============================================================
-- SAMPLE DATA FOR enjoy_learning_db
-- Topic: Animal (tạo mới)
-- 1 part duy nhất: Animal
-- 11 vocab + session 1..4
--   FLASHCARD, MATCH_WORD, SPEAKING, RE_ORDER (không có DRAG_DROP)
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
-- 1. TOPIC: Animal (tạo mới)
-- ------------------------------------------------------------
INSERT INTO `topics`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `description`, `order_index`, `thumbnail_url`, `title`, `level_id`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'Animals', 10,
 'https://example.com/placeholder-animal-thumbnail.webp',
 'Animal', @level_pre_a1);

SET @topic_animal := LAST_INSERT_ID();

SELECT @topic_animal AS topic_animal_id;

-- ------------------------------------------------------------
-- 2. PART: Animal
-- ------------------------------------------------------------
INSERT INTO `parts`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `title`, `topic_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1, 'Animal', @topic_animal);

SET @part_animal := LAST_INSERT_ID();

SELECT @part_animal AS part_animal_id;

-- ------------------------------------------------------------
-- 3. VOCABULARIES (11 từ)
-- ------------------------------------------------------------

-- animals
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=animals&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/animals.webp',
 'động vật', 'animals');
SET @v_animals := LAST_INSERT_ID();

-- zebra
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=zebra&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/zebra.webp',
 'ngựa vằn', 'zebra');
SET @v_zebra := LAST_INSERT_ID();

-- hippo
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=hippo&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/hippo.webp',
 'hà mã', 'hippo');
SET @v_hippo := LAST_INSERT_ID();

-- giraffe
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=giraffe&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/giraffe.webp',
 'hươu cao cổ', 'giraffe');
SET @v_giraffe := LAST_INSERT_ID();

-- bear
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=bear&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/bear.webp',
 'con gấu', 'bear');
SET @v_bear := LAST_INSERT_ID();

-- polar bear
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=polar+bear&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/polar_bear.webp',
 'gấu Bắc Cực', 'polar bear');
SET @v_polar_bear := LAST_INSERT_ID();

-- crocodile
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=crocodile&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/crocodile.webp',
 'cá sấu', 'crocodile');
SET @v_crocodile := LAST_INSERT_ID();

-- lizard
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=lizard&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/lizard.webp',
 'thằn lằn', 'lizard');
SET @v_lizard := LAST_INSERT_ID();

-- monkey
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=monkey&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/monkey.webp',
 'con khỉ', 'monkey');
SET @v_monkey := LAST_INSERT_ID();

-- snake
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=snake&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/snake.webp',
 'con rắn', 'snake');
SET @v_snake := LAST_INSERT_ID();

-- tiger
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=tiger&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/tiger.webp',
 'con hổ', 'tiger');
SET @v_tiger := LAST_INSERT_ID();

-- ------------------------------------------------------------
-- 4. PART_VOCABULARIES (nối part Animal với 11 vocab)
-- ------------------------------------------------------------
INSERT INTO `part_vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `part_id`, `vocabulary_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1,  @part_animal, @v_animals),
(NOW(), 1, 0, NOW(), 1, 2,  @part_animal, @v_zebra),
(NOW(), 1, 0, NOW(), 1, 3,  @part_animal, @v_hippo),
(NOW(), 1, 0, NOW(), 1, 4,  @part_animal, @v_giraffe),
(NOW(), 1, 0, NOW(), 1, 5,  @part_animal, @v_bear),
(NOW(), 1, 0, NOW(), 1, 6,  @part_animal, @v_polar_bear),
(NOW(), 1, 0, NOW(), 1, 7,  @part_animal, @v_crocodile),
(NOW(), 1, 0, NOW(), 1, 8,  @part_animal, @v_lizard),
(NOW(), 1, 0, NOW(), 1, 9,  @part_animal, @v_monkey),
(NOW(), 1, 0, NOW(), 1, 10, @part_animal, @v_snake),
(NOW(), 1, 0, NOW(), 1, 11, @part_animal, @v_tiger);

-- ------------------------------------------------------------
-- 5. SESSIONS (4 vòng, payload NULL)
-- ------------------------------------------------------------

-- Vòng 1: FLASHCARD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Flashcard animal vocabulary', 'FLASHCARD', 1, NULL,
 'Flashcard: Animal', @part_animal);

-- Vòng 2: MATCH_WORD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Match word animal vocabulary', 'MATCH_WORD', 2, NULL,
 'Match Word: Animal', @part_animal);

-- Vòng 3: SPEAKING
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Speaking animal vocabulary', 'SPEAKING', 3, NULL,
 'Speaking: Animal', @part_animal);

-- Vòng 4: RE_ORDER
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Re-order animal vocabulary', 'RE_ORDER', 4, NULL,
 'Re-order: Animal', @part_animal);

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
  'title', 'Grammar: There is / There are + Prepositions',
  'blocks', JSON_ARRAY(
    JSON_OBJECT('order', 1,  'type', 'TEXT_SPEECH', 'text', 'Let''s learn grammar!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let''s+learn+grammar!&type=2'),
    JSON_OBJECT('order', 2,  'type', 'TEXT_SPEECH', 'text', 'We use "There is/There are" to say what we see, and we add a Preposition to say where it is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=We+use+There+is+There+are+to+say+what+we+see,+and+we+add+a+Preposition+to+say+where+it+is.&type=2'),
    JSON_OBJECT('order', 3,  'type', 'EXPLANATION', 'text', 'For singular nouns'),
    JSON_OBJECT('order', 4,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/grammar_1.webp'),
    JSON_OBJECT('order', 5,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/grammar_2.webp'),
    JSON_OBJECT('order', 6,  'type', 'EXPLANATION', 'text', 'For plural nouns'),
    JSON_OBJECT('order', 7,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/grammar_3.webp'),
    JSON_OBJECT('order', 8,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/grammar_4.webp'),
    JSON_OBJECT('order', 9,  'type', 'TEXT_SPEECH', 'text', 'Quick check! Look and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Look+and+choose+the+correct+answer:&type=2'),
    JSON_OBJECT('order', 10, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/grammar_5.webp'),
    JSON_OBJECT('order', 11, 'type', 'QUESTION',    'text', 'There [] an elephant [] the bus.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+is+an+elephant+next+to+the+bus.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','is - next to','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','are - next to','is_correct',FALSE))),
    JSON_OBJECT('order', 12, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/grammar_6.webp'),
    JSON_OBJECT('order', 13, 'type', 'QUESTION',    'text', '[] are monkeys [] the motorbike.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+are+monkeys+on+the+motorbike.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','There - on','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','This - on','is_correct',FALSE))),
    JSON_OBJECT('order', 14, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/grammar_7.webp'),
    JSON_OBJECT('order', 15, 'type', 'QUESTION',    'text', '[] a tiger on the lorry? - Yes, there is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+tiger+on+the+lorry?+-+Yes,+there+is.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Is there','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','Are there','is_correct',FALSE))),
    JSON_OBJECT('order', 16, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/grammar_8.webp'),
    JSON_OBJECT('order', 17, 'type', 'QUESTION',    'text', 'There [] any crocodiles in the shop.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+aren%27t+any+crocodiles+in+the+shop.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','aren''t','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','isn''t','is_correct',FALSE)))
  )
),
 'Grammar: There is / There are + Prepositions', @part_animal);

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
  'title', 'Fill in Blank: There is / There are + Prepositions',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'There is a giraffe [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/fill_in_blank_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+is+a+giraffe+under+the+tree.&type=2',
      'answer', 'under the tree',
      'distractors', JSON_ARRAY('on the tree')
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'Are there zebras []?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/fill_in_blank_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+zebras+in+the+shop%3F&type=2',
      'answer', 'in the shop',
      'distractors', JSON_ARRAY('in the park')
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Are there any snakes []? - Yes, there are.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/fill_in_blank_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+snakes+under+the+car%3F+-+Yes%2C+there+are.&type=2',
      'answer', 'under the car',
      'distractors', JSON_ARRAY('under the lorry')
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'There isn''t a lizard [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/fill_in_blank_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+isn%27t+a+lizard+in+the+park.&type=2',
      'answer', 'in the park',
      'distractors', JSON_ARRAY('on the park')
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', '[] a tiger next to the flowers? - Yes, there is.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/fill_in_blank_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+tiger+next+to+the+flowers%3F+-+Yes%2C+there+is.&type=2',
      'answer', 'Is there',
      'distractors', JSON_ARRAY('Are there')
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', '[] any giraffes under the tree? - No, [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/fill_in_blank_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+giraffes+under+the+tree%3F+-+No%2C+there+aren%27t.&type=2',
      'answer', 'Are there | there aren''t',
      'distractors', JSON_ARRAY('there are')
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', '[] there a lizard on the motorbike? - Yes, there is.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/fill_in_blank_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+lizard+on+the+motorbike%3F+-+Yes%2C+there+is.&type=2',
      'answer', 'Is',
      'distractors', JSON_ARRAY('Are')
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'Are there any hippos in the garden? - No, there aren''t. [] two crocodiles.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/fill_in_blank_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+hippos+in+the+garden%3F+-+No%2C+there+aren%27t.+There+are+two+crocodiles.&type=2',
      'answer', 'There are',
      'distractors', JSON_ARRAY('There is')
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', 'Is there a tiger next to the bus stop? - Yes, there [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/fill_in_blank_9.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+tiger+next+to+the+bus+stop%3F+-+Yes%2C+there+is.&type=2',
      'answer', 'is',
      'distractors', JSON_ARRAY('are')
    ),
    JSON_OBJECT(
      'order', 10,
      'sentence', 'Is there a zebra next to the car? - No, there []. There is a snake.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/fill_in_blank_10.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+zebra+next+to+the+car%3F+-+No%2C+there+isn%27t.+There+is+a+snake.&type=2',
      'answer', 'isn''t',
      'distractors', JSON_ARRAY('aren''t')
    ),
    JSON_OBJECT(
      'order', 11,
      'sentence', '[] an elephant on the train? - Yes, there is.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/fill_in_blank_11.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+an+elephant+on+the+train%3F+-+Yes%2C+there+is.&type=2',
      'answer', 'Is there',
      'distractors', JSON_ARRAY('Are there')
    ),
    JSON_OBJECT(
      'order', 12,
      'sentence', 'Are there any snakes []? - No, there aren''t. There are three monkeys.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/fill_in_blank_12.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+snakes+under+the+car%3F+-+No%2C+there+aren%27t.+There+are+three+monkeys.&type=2',
      'answer', 'under the car',
      'distractors', JSON_ARRAY('on the car')
    )
  )
),
 'Fill in Blank: There is / There are + Prepositions', @part_animal);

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
  'title', 'Re-order Sentence: there is/are (cont.) (Challenge 2)',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'There are two hippos in the house.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/re_order_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+are+two+hippos+in+the+house.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'There is a monkey under the tree.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/re_order_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+is+a+monkey+under+the+tree.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'There isn''t a snake in the garden.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/re_order_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+isn%27t+a+snake+in+the+garden.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'There aren''t any zebras next to the lorry.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/re_order_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+aren%27t+any+zebras+next+to+the+lorry.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Are there any tigers on the bus?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/re_order_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+tigers+on+the+bus%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Yes, there is.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/re_order_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+there+is.&type=2'
    )
  )
),
 'Re-order Sentence: there is/are (cont.) (Challenge 2)', @part_animal);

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
  'title', 'Speaking Sentence: Animals',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'There is a polar bear in the house.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/speaking_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+is+a+polar+bear+in+the+house.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'There are monkeys on the motorbike.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/speaking_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+are+monkeys+on+the+motorbike.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Is there a hippo next to the flowers?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/speaking_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+hippo+next+to+the+flowers%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Are there zebras in the park?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/speaking_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+zebras+in+the+park%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'There isn''t a snake in the garden.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/speaking_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+isn%27t+a+snake+in+the+garden.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'There aren''t any monkeys under the car.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Animal/speaking_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+aren%27t+any+monkeys+under+the+car.&type=2'
    )
  )
),
 'Speaking Sentence: Animals', @part_animal);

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
  'title', 'Conversation: There is / There are',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'question', JSON_OBJECT('type', 'question', 'text', 'Is there a giraffe in the shop?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+giraffe+in+the+shop%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, there is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+there+is.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, there are.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+there+are.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 2,
      'question', JSON_OBJECT('type', 'question', 'text', 'Yes, there is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+there+is.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Is there a snake under the flowers?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+snake+under+the+flowers%3F&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Are there any snakes on the flowers?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+snakes+on+the+flowers%3F&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 3,
      'question', JSON_OBJECT('type', 'question', 'text', 'Are there two monkeys on the bus?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+two+monkeys+on+the+bus%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'No, there aren''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+there+aren%27t.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, there isn''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+there+isn%27t.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 4,
      'question', JSON_OBJECT('type', 'question', 'text', 'Is there a zebra in the car?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+zebra+in+the+car%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, there is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+there+is.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, there are.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+there+are.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 5,
      'question', JSON_OBJECT('type', 'question', 'text', 'No, there aren''t. There are two crocodiles.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+there+aren%27t.+There+are+two+crocodiles.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Are there two lizards on the motorbike?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+two+lizards+on+the+motorbike%3F&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Is there a lizard on the motorbike?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+lizard+on+the+motorbike%3F&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 6,
      'question', JSON_OBJECT('type', 'question', 'text', 'Yes, there are.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+there+are.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Are there two elephants in the park?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+two+elephants+in+the+park%3F&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Is there an elephant in the park?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+an+elephant+in+the+park%3F&type=2', 'is_correct', FALSE)
      )
    )
  )
),
 'Conversation: There is / There are', @part_animal);