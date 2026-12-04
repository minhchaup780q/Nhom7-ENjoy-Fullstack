-- ============================================================
-- SAMPLE DATA FOR enjoy_learning_db
-- Topic: Describing things (tạo mới)
-- Part: Describing things 1 (part duy nhất)
-- 17 vocab + session 1..5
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
-- 1. TOPIC: Describing things (tạo mới)
-- ------------------------------------------------------------
INSERT INTO `topics`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `description`, `order_index`, `thumbnail_url`, `title`, `level_id`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'Describing things and animals', 6,
 'https://example.com/placeholder-describing-things-thumbnail.webp',
 'Describing things', @level_pre_a1);

SET @topic_describing := LAST_INSERT_ID();

SELECT @topic_describing AS topic_describing_id;

-- ------------------------------------------------------------
-- 2. PART: Describing things 1
-- ------------------------------------------------------------
INSERT INTO `parts`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `title`, `topic_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1, 'Describing things 1', @topic_describing);

SET @part_describing_1 := LAST_INSERT_ID();

SELECT @part_describing_1 AS part_describing_1_id;

-- ------------------------------------------------------------
-- 3. VOCABULARIES (17 từ)
-- ------------------------------------------------------------

-- young
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=young&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/young.webp',
 'trẻ', 'young');
SET @v_young := LAST_INSERT_ID();

-- old
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=old&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/old.webp',
 'già', 'old');
SET @v_old := LAST_INSERT_ID();

-- long
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=long&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/long.webp',
 'dài', 'long');
SET @v_long := LAST_INSERT_ID();

-- short
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=short&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/short.webp',
 'ngắn', 'short');
SET @v_short := LAST_INSERT_ID();

-- small
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=small&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/small.webp',
 'nhỏ', 'small');
SET @v_small := LAST_INSERT_ID();

-- big
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=big&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/big.webp',
 'to', 'big');
SET @v_big := LAST_INSERT_ID();

-- nice
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=nice&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/nice.webp',
 'tốt', 'nice');
SET @v_nice := LAST_INSERT_ID();

-- duck
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=duck&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/duck.webp',
 'con vịt', 'duck');
SET @v_duck := LAST_INSERT_ID();

-- dog
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=dog&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/dog.webp',
 'con chó', 'dog');
SET @v_dog := LAST_INSERT_ID();

-- chicken
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=chicken&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/chicken.webp',
 'con gà', 'chicken');
SET @v_chicken := LAST_INSERT_ID();

-- cat
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=cat&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/cat.webp',
 'con mèo', 'cat');
SET @v_cat := LAST_INSERT_ID();

-- sheep
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=sheep&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/sheep.webp',
 'con cừu', 'sheep');
SET @v_sheep := LAST_INSERT_ID();

-- goat
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=goat&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/goat.webp',
 'con dê', 'goat');
SET @v_goat := LAST_INSERT_ID();

-- spider
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=spider&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/spider.webp',
 'con nhện', 'spider');
SET @v_spider := LAST_INSERT_ID();

-- horse
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=horse&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/horse.webp',
 'con ngựa', 'horse');
SET @v_horse := LAST_INSERT_ID();

-- cow
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=cow&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/cow.webp',
 'con bò', 'cow');
SET @v_cow := LAST_INSERT_ID();

-- donkey
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=donkey&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/donkey.webp',
 'con lừa', 'donkey');
SET @v_donkey := LAST_INSERT_ID();

-- ------------------------------------------------------------
-- 4. PART_VOCABULARIES (nối part Describing things 1 với 17 vocab)
-- ------------------------------------------------------------
INSERT INTO `part_vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `part_id`, `vocabulary_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1,  @part_describing_1, @v_young),
(NOW(), 1, 0, NOW(), 1, 2,  @part_describing_1, @v_old),
(NOW(), 1, 0, NOW(), 1, 3,  @part_describing_1, @v_long),
(NOW(), 1, 0, NOW(), 1, 4,  @part_describing_1, @v_short),
(NOW(), 1, 0, NOW(), 1, 5,  @part_describing_1, @v_small),
(NOW(), 1, 0, NOW(), 1, 6,  @part_describing_1, @v_big),
(NOW(), 1, 0, NOW(), 1, 7,  @part_describing_1, @v_nice),
(NOW(), 1, 0, NOW(), 1, 8,  @part_describing_1, @v_duck),
(NOW(), 1, 0, NOW(), 1, 9,  @part_describing_1, @v_dog),
(NOW(), 1, 0, NOW(), 1, 10, @part_describing_1, @v_chicken),
(NOW(), 1, 0, NOW(), 1, 11, @part_describing_1, @v_cat),
(NOW(), 1, 0, NOW(), 1, 12, @part_describing_1, @v_sheep),
(NOW(), 1, 0, NOW(), 1, 13, @part_describing_1, @v_goat),
(NOW(), 1, 0, NOW(), 1, 14, @part_describing_1, @v_spider),
(NOW(), 1, 0, NOW(), 1, 15, @part_describing_1, @v_horse),
(NOW(), 1, 0, NOW(), 1, 16, @part_describing_1, @v_cow),
(NOW(), 1, 0, NOW(), 1, 17, @part_describing_1, @v_donkey);

-- ------------------------------------------------------------
-- 5. SESSIONS (5 vòng)
-- ------------------------------------------------------------

-- Vòng 1: FLASHCARD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Flashcard describing things vocabulary', 'FLASHCARD', 1, NULL,
 'Flashcard: Describing things', @part_describing_1);

-- Vòng 2: MATCH_WORD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Match word describing things vocabulary', 'MATCH_WORD', 2, NULL,
 'Match Word: Describing things', @part_describing_1);

-- Vòng 3: SPEAKING
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Speaking describing things vocabulary', 'SPEAKING', 3, NULL,
 'Speaking: Describing things', @part_describing_1);

-- Vòng 4: RE_ORDER
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Re-order describing things vocabulary', 'RE_ORDER', 4, NULL,
 'Re-order: Describing things', @part_describing_1);

-- Vòng 5: DRAG_DROP
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Drag drop describing things vocabulary', 'DRAG_DROP', 5,
 JSON_OBJECT(
  'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/drag_drop_describingthings.webp',
  'audio_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/drag_drop_descibing_things1.mp3',
  'coordinates', JSON_ARRAY(
    JSON_OBJECT('word','Leo',   'x',0,      'y',0.3111,'width',0.1313,'height',0.0788),
    JSON_OBJECT('word','Nina',  'x',0.333,  'y',0.4312,'width',0.1313,'height',0.0788),
    JSON_OBJECT('word','Max',   'x',0.7841, 'y',0.329, 'width',0.1313,'height',0.0788),
    JSON_OBJECT('word','Rin',   'x',0.753,  'y',0.7841,'width',0.1313,'height',0.0788),
    JSON_OBJECT('word','Molly', 'x',0.468,  'y',0.7353,'width',0.1313,'height',0.0788),
    JSON_OBJECT('word','Bam',   'x',0.0417, 'y',0.724, 'width',0.1313,'height',0.0788)
  )
),
 'Drag Drop: Describing things', @part_describing_1);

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
  'title', 'Be + Adjectives (singular/plural)',
  'blocks', JSON_ARRAY(
    JSON_OBJECT('order', 1,  'type', 'TEXT_SPEECH', 'text', 'We use is / are + adjective to describe someone or something.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=We+use+is+are+adjective+to+describe+someone+or+something.&type=2'),
    JSON_OBJECT('order', 2,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/grammar_part1_1.webp'),
    JSON_OBJECT('order', 3,  'type', 'EXPLANATION', 'text', 'In the first picture, there is one dog, so we use "He is". The dog looks old, so we say: "He is (He''s) old". In the negative form, we say: "He is not (isn''t) young."'),
    JSON_OBJECT('order', 4,  'type', 'EXPLANATION', 'text', 'When someone asks, "Is he old?", we can answer "Yes, he is." if the dog looks old, or "No, he isn''t." if the dog doesn''t look old.'),
    JSON_OBJECT('order', 5,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/grammar_part1_2.webp'),
    JSON_OBJECT('order', 6,  'type', 'EXPLANATION', 'text', 'In the second picture, there are three spiders, so we use "are" + adjective. The spiders look small, so we say: "They''re small." In the negative form, we say: "They aren''t big."'),
    JSON_OBJECT('order', 7,  'type', 'EXPLANATION', 'text', 'When someone asks "Are they small?", we can answer "Yes, they are" if the spiders look small or "No, they aren''t" if the spiders don''t look small.'),
    JSON_OBJECT('order', 8,  'type', 'TEXT_SPEECH', 'text', 'We use an adjective before a noun to describe that noun.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=We+use+an+adjective+before+a+noun+to+describe+that+noun.&type=2'),
    JSON_OBJECT('order', 9,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/grammar_part1_3.webp'),
    JSON_OBJECT('order', 10, 'type', 'EXPLANATION', 'text', 'Here, the arrow points at the small dog, so we say "a small dog". "Small" is the adjective to describe the dog.'),
    JSON_OBJECT('order', 11, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/grammar_part1_4.webp'),
    JSON_OBJECT('order', 12, 'type', 'EXPLANATION', 'text', 'In this picture, there are three spiders, we use "small" to describe them, so we say "small spiders".'),
    JSON_OBJECT('order', 13, 'type', 'TEXT_SPEECH', 'text', 'Now choose the correct answers.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Now+choose+the+correct+answers.&type=2'),
    JSON_OBJECT('order', 14, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/grammar_part1_5.webp'),
    JSON_OBJECT('order', 15, 'type', 'QUESTION',    'text', 'The cat [] beautiful.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=The+cat+is+beautiful.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','is','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','are','is_correct',FALSE), JSON_OBJECT('id','opt_3','text','aren''t','is_correct',FALSE))),
    JSON_OBJECT('order', 16, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/grammar_part1_6.webp'),
    JSON_OBJECT('order', 17, 'type', 'QUESTION',    'text', 'The horses [] small.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=The+horses+are+small.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','are','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','is','is_correct',FALSE), JSON_OBJECT('id','opt_3','text','isn''t','is_correct',FALSE))),
    JSON_OBJECT('order', 18, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/grammar_part1_7.webp'),
    JSON_OBJECT('order', 19, 'type', 'QUESTION',    'text', 'It is a [].', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=It+is+a+big+cow.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','big cow','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','cow big','is_correct',FALSE), JSON_OBJECT('id','opt_3','text','cow small','is_correct',FALSE))),
    JSON_OBJECT('order', 20, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/grammar_part1_8.webp'),
    JSON_OBJECT('order', 21, 'type', 'QUESTION',    'text', 'The sheep has got a [].', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=The+sheep+has+got+a+pink+nose.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','pink nose','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','nose pink','is_correct',FALSE), JSON_OBJECT('id','opt_3','text','nose green','is_correct',FALSE)))
  )
),
 'Be + Adjectives (singular/plural)', @part_describing_1);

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
  'title', 'Fill in Blank: Describing Things',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'She is a [] horse.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part1_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+is+a+pink+horse.&type=2',
      'answer', 'pink',
      'distractors', JSON_ARRAY('white', 'black', 'brown')
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'I''ve got a small [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part1_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I%27ve+got+a+small+dog.&type=2',
      'answer', 'dog',
      'distractors', JSON_ARRAY('cat', 'duck', 'chicken')
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'The [] is on the fence.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part1_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=The+spider+is+on+the+fence.&type=2',
      'answer', 'spider',
      'distractors', JSON_ARRAY('goat', 'cow', 'cat')
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Are they small chickens? Yes, they [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part1_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+they+small+chickens%3F+Yes%2C+they+are.&type=2',
      'answer', 'are',
      'distractors', JSON_ARRAY('is', 'isn''t', 'aren''t')
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Grandma [] got a cat.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part1_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Grandma+hasn%27t+got+a+cat.&type=2',
      'answer', 'hasn''t',
      'distractors', JSON_ARRAY('''ve', 'haven''t', 'has')
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Little Duck [] happy.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part1_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Little+Duck+is+happy.&type=2',
      'answer', 'is',
      'distractors', JSON_ARRAY('are', 'isn''t', 'aren''t')
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'Little Duck [] yellow.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part1_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Little+Duck+is+yellow.&type=2',
      'answer', 'is',
      'distractors', JSON_ARRAY('isn''t', 'are')
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'It [] a sad dog.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part1_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=It+isn%27t+a+sad+dog.&type=2',
      'answer', 'isn''t',
      'distractors', JSON_ARRAY('is', 'aren''t')
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', 'They [] pink chickens.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part1_9.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+aren%27t+pink+chickens.&type=2',
      'answer', 'aren''t',
      'distractors', JSON_ARRAY('is', 'isn''t')
    ),
    JSON_OBJECT(
      'order', 10,
      'sentence', 'Is it a nice cat? - Yes, it [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part1_10.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+it+a+nice+cat%3F+-+Yes%2C+it+is.&type=2',
      'answer', 'is',
      'distractors', JSON_ARRAY('isn''t', 'are')
    ),
    JSON_OBJECT(
      'order', 11,
      'sentence', 'There is a [] at the Rainbow Farm.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part1_11.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+is+a+blue+cow+at+the+Rainbow+Farm.&type=2',
      'answer', 'blue cow',
      'distractors', JSON_ARRAY('cow blue', 'green cow')
    ),
    JSON_OBJECT(
      'order', 12,
      'sentence', 'The spider is small. It is a [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part1_12.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=The+spider+is+small.+It+is+a+small+spider.&type=2',
      'answer', 'small spider',
      'distractors', JSON_ARRAY('spider small', 'big spider')
    )
  )
),
 'Fill in Blank: Describing Things', @part_describing_1);
-- ============================================================
-- SESSION 8: RE_ORDER_SENTENCE  (order_index = 8)
--   Ảnh: DescribingThings/re_order_1..6.webp (temp placeholder)
-- ============================================================
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 NULL, 'RE_ORDER_SENTENCE', 8,
 JSON_OBJECT(
  'title', 'Re-order Sentence: Describing with Adjectives',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'Look! The cow is blue. It''s next to the pink horse.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/re_order_part1_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Look%21+The+cow+is+blue.+It%27s+next+to+the+pink+horse.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'He''s got a nice cat.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/re_order_part1_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=He%27s+got+a+nice+cat.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'The chickens have got small feet.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/re_order_part1_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=The+chickens+have+got+small+feet.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'No, she isn''t. She''s a young horse.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/re_order_part1_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+she+isn%27t.+She%27s+a+young+horse.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Yes, it is. It isn''t big. It''s small.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/re_order_part1_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+it+is.+It+isn%27t+big.+It%27s+small.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'They''ve got one Wisdom Stone from Little Duck.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/re_order_part1_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They%27ve+got+one+Wisdom+Stone+from+Little+Duck.&type=2'
    )
  )
),
 'Re-order Sentence: Describing with Adjectives', @part_describing_1);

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
  'title', 'Speaking Sentence: Describing Things',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'a small spider',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/speaking_part1_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=a+small+spider&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'He is a small spider.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/speaking_part1_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+is+a+small+spider.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'an old horse',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/speaking_part1_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=an+old+horse&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'They aren''t old horses.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/speaking_part1_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+aren%27t+old+horses.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'a nice cat',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/speaking_part1_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=a+nice+cat&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'I''ve got a nice cat.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/speaking_part1_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I%27ve+got+a+nice+cat.&type=2'
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'a big chicken',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/speaking_part1_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=a+big+chicken&type=2'
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'She is a big chicken.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/speaking_part1_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+is+a+big+chicken.&type=2'
    )
  )
),
 'Speaking Sentence: Describing Things', @part_describing_1);

-- ============================================================
-- SESSION 10: CONVERSATION  (order_index = 10)
--   Dùng `distractors` array (2 phần tử / item)
-- ============================================================
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 NULL, 'CONVERSATION', 10,
 JSON_OBJECT(
  'title', 'Conversation: Describing Things',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'question', JSON_OBJECT('type', 'question', 'text', 'Is this your horse?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+this+your+horse%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, it is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+it+is.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, it isn''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+it+isn%27t.&type=2', 'is_correct', FALSE),
        JSON_OBJECT('type', 'distractor', 'text', 'No, it is my horse.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+it+is+my+horse.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 2,
      'question', JSON_OBJECT('type', 'question', 'text', 'Have you got a nice dog?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+you+got+a+nice+dog%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, I''ve got a nice dog.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+I%27ve+got+a+nice+dog.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, he is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+he+is.&type=2', 'is_correct', FALSE),
        JSON_OBJECT('type', 'distractor', 'text', 'He is on the farm.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+is+on+the+farm.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 3,
      'question', JSON_OBJECT('type', 'question', 'text', 'Is he your spider?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+he+your+spider%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'No, I haven''t got a spider.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+I+haven%27t+got+a+spider.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, he is next to me.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+he+is+next+to+me.&type=2', 'is_correct', FALSE),
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, he isn''t. He is Mel.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+he+isn%27t.+He+is+Mel.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 4,
      'question', JSON_OBJECT('type', 'question', 'text', 'Have your donkeys got short ears?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+your+donkeys+got+short+ears%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'No, they''ve got long ears.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+they%27ve+got+long+ears.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, they haven''t. They are my friends.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+they+haven%27t.+They+are+my+friends.&type=2', 'is_correct', FALSE),
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, they are. They are my donkeys.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+they+are.+They+are+my+donkeys.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 5,
      'question', JSON_OBJECT('type', 'question', 'text', 'Are your chickens big?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+your+chickens+big%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, they are. They are under the tree.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+they+are.+They+are+under+the+tree.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, they are. They are my chickens.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+they+are.+They+are+my+chickens.&type=2', 'is_correct', FALSE),
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, they aren''t chickens.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+they+aren%27t+chickens.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 6,
      'question', JSON_OBJECT('type', 'question', 'text', 'Have you got three goats?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+you+got+three+goats%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'No, I''ve got six goats.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+I%27ve+got+six+goats.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, I''ve got three chickens.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+I%27ve+got+three+chickens.&type=2', 'is_correct', FALSE),
        JSON_OBJECT('type', 'distractor', 'text', 'No, they are big.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+they+are+big.&type=2', 'is_correct', FALSE)
      )
    )
  )
),
 'Conversation: Describing Things', @part_describing_1);