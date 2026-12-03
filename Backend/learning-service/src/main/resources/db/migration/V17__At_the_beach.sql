-- ============================================================
-- SAMPLE DATA FOR enjoy_learning_db
-- Topic: At the beach (tạo mới)
-- 1 part duy nhất: At the beach
-- 13 vocab + session 1..4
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
-- 1. TOPIC: At the beach (tạo mới)
-- ------------------------------------------------------------
INSERT INTO `topics`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `description`, `order_index`, `thumbnail_url`, `title`, `level_id`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'At the beach', 17,
 'https://example.com/placeholder-at-the-beach-thumbnail.webp',
 'At the beach', @level_pre_a1);

SET @topic_at_the_beach := LAST_INSERT_ID();

SELECT @topic_at_the_beach AS topic_at_the_beach_id;

-- ------------------------------------------------------------
-- 2. PART: At the beach
-- ------------------------------------------------------------
INSERT INTO `parts`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `title`, `topic_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1, 'At the beach', @topic_at_the_beach);

SET @part_at_the_beach := LAST_INSERT_ID();

SELECT @part_at_the_beach AS part_at_the_beach_id;

-- ------------------------------------------------------------
-- 3. VOCABULARIES (13 từ)
-- ------------------------------------------------------------

-- at the beach
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=at+the+beach&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/at_the_beach.webp',
 'ở bãi biển', 'at the beach');
SET @v_at_the_beach := LAST_INSERT_ID();

-- beach
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=beach&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/beach.webp',
 'bãi biển', 'beach');
SET @v_beach := LAST_INSERT_ID();

-- boat
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=boat&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/boat.webp',
 'con thuyền', 'boat');
SET @v_boat := LAST_INSERT_ID();

-- fish
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=fish&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/fish.webp',
 'con cá', 'fish');
SET @v_fish := LAST_INSERT_ID();

-- in a boat
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=in+a+boat&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/in_a_boat.webp',
 'ở trên thuyền', 'in a boat');
SET @v_in_a_boat := LAST_INSERT_ID();

-- in the sea
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=in+the+sea&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/in_the_sea.webp',
 'ở dưới biển', 'in the sea');
SET @v_in_the_sea := LAST_INSERT_ID();

-- in the sun
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=in+the+sun&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/in_the_sun.webp',
 'dưới ánh nắng', 'in the sun');
SET @v_in_the_sun := LAST_INSERT_ID();

-- jellyfish
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=jellyfish&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/jellyfish.webp',
 'con sứa', 'jellyfish');
SET @v_jellyfish := LAST_INSERT_ID();

-- on the sand
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=on+the+sand&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/on_the_sand.webp',
 'trên mặt cát', 'on the sand');
SET @v_on_the_sand := LAST_INSERT_ID();

-- sand
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=sand&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/sand.webp',
 'cát', 'sand');
SET @v_sand := LAST_INSERT_ID();

-- sea
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=sea&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/sea.webp',
 'biển', 'sea');
SET @v_sea := LAST_INSERT_ID();

-- shell
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=shell&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/shell.webp',
 'vỏ sò', 'shell');
SET @v_shell := LAST_INSERT_ID();

-- sun
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=sun&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/sun.webp',
 'mặt trời', 'sun');
SET @v_sun := LAST_INSERT_ID();

-- ------------------------------------------------------------
-- 4. PART_VOCABULARIES (nối part At the beach với 13 vocab)
-- ------------------------------------------------------------
INSERT INTO `part_vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `part_id`, `vocabulary_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1,  @part_at_the_beach, @v_at_the_beach),
(NOW(), 1, 0, NOW(), 1, 2,  @part_at_the_beach, @v_beach),
(NOW(), 1, 0, NOW(), 1, 3,  @part_at_the_beach, @v_boat),
(NOW(), 1, 0, NOW(), 1, 4,  @part_at_the_beach, @v_fish),
(NOW(), 1, 0, NOW(), 1, 5,  @part_at_the_beach, @v_in_a_boat),
(NOW(), 1, 0, NOW(), 1, 6,  @part_at_the_beach, @v_in_the_sea),
(NOW(), 1, 0, NOW(), 1, 7,  @part_at_the_beach, @v_in_the_sun),
(NOW(), 1, 0, NOW(), 1, 8,  @part_at_the_beach, @v_jellyfish),
(NOW(), 1, 0, NOW(), 1, 9,  @part_at_the_beach, @v_on_the_sand),
(NOW(), 1, 0, NOW(), 1, 10, @part_at_the_beach, @v_sand),
(NOW(), 1, 0, NOW(), 1, 11, @part_at_the_beach, @v_sea),
(NOW(), 1, 0, NOW(), 1, 12, @part_at_the_beach, @v_shell),
(NOW(), 1, 0, NOW(), 1, 13, @part_at_the_beach, @v_sun);

-- ------------------------------------------------------------
-- 5. SESSIONS (4 vòng, payload NULL)
-- ------------------------------------------------------------

-- Vòng 1: FLASHCARD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Flashcard at the beach vocabulary', 'FLASHCARD', 1, NULL,
 'Flashcard: At the beach', @part_at_the_beach);

-- Vòng 2: MATCH_WORD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Match word at the beach vocabulary', 'MATCH_WORD', 2, NULL,
 'Match Word: At the beach', @part_at_the_beach);

-- Vòng 3: SPEAKING
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Speaking at the beach vocabulary', 'SPEAKING', 3, NULL,
 'Speaking: At the beach', @part_at_the_beach);

-- Vòng 4: RE_ORDER
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Re-order at the beach vocabulary', 'RE_ORDER', 4, NULL,
 'Re-order: At the beach', @part_at_the_beach);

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
  'title', 'Grammar: Adverbs of Place & Can Questions',
  'blocks', JSON_ARRAY(
    JSON_OBJECT('order', 1,  'type', 'TEXT_SPEECH', 'text', 'Let''s learn grammar!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let''s+learn+grammar!&type=2'),
    JSON_OBJECT('order', 2,  'type', 'TEXT_SPEECH', 'text', 'First, how to use adverbs of place after like / enjoy + V-ing!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=First,+how+to+use+adverbs+of+place+after+like+enjoy+V-ing!&type=2'),
    JSON_OBJECT('order', 3,  'type', 'EXPLANATION', 'text', 'We can add a place at the end of the sentence to show where we like doing our favorite activities!'),
    JSON_OBJECT('order', 4,  'type', 'EXPLANATION', 'text', 'Structure: Subject + like / enjoy + Verb-ing + Place'),
    JSON_OBJECT('order', 5,  'type', 'EXPLANATION', 'text', 'Remember these adverbs of place!'),
    JSON_OBJECT('order', 6,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/grammar_1.webp'),
    JSON_OBJECT('order', 7,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/grammar_2.webp'),
    JSON_OBJECT('order', 8,  'type', 'TEXT_SPEECH', 'text', 'Quick check! Look and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Look+and+choose+the+correct+answer:&type=2'),
    JSON_OBJECT('order', 9,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/grammar_3.webp'),
    JSON_OBJECT('order', 10, 'type', 'QUESTION',    'text', 'I like swimming [].', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+swimming+in+the+sea.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','in the sea','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','on the sea','is_correct',FALSE))),
    JSON_OBJECT('order', 11, 'type', 'QUESTION',    'text', 'I enjoy walking [].', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+enjoy+walking+on+the+sand.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','on the sand','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','in the sand','is_correct',FALSE))),
    JSON_OBJECT('order', 12, 'type', 'TEXT_SPEECH', 'text', 'Next, how to ask questions with "Can"!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Next,+how+to+ask+questions+with+Can!&type=2'),
    JSON_OBJECT('order', 13, 'type', 'EXPLANATION', 'text', '1. Asking about actions (What can you do...?)'),
    JSON_OBJECT('order', 14, 'type', 'EXPLANATION', 'text', 'Use this to ask what someone is able to do in a place.'),
    JSON_OBJECT('order', 15, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/grammar_4.webp'),
    JSON_OBJECT('order', 16, 'type', 'EXPLANATION', 'text', '2. Asking about seeing things (What can you see...?)'),
    JSON_OBJECT('order', 17, 'type', 'EXPLANATION', 'text', 'Use this to ask what someone can spot with their eyes in a specific place.'),
    JSON_OBJECT('order', 18, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/grammar_5.webp'),
    JSON_OBJECT('order', 19, 'type', 'TEXT_SPEECH', 'text', 'Quick check! Listen and fill in the blanks.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Listen+and+fill+in+the+blanks.&type=2'),
    JSON_OBJECT('order', 20, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/grammar_6.webp'),
    JSON_OBJECT('order', 21, 'type', 'QUESTION',    'text', 'What can you [] at the beach? - I can swim.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+can+you+do+at+the+beach?+-+I+can+swim.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','do','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','doing','is_correct',FALSE)))
  )
),
 'Grammar: Adverbs of Place & Can Questions', @part_at_the_beach);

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
  'title', 'Fill in Blank: At the Beach',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'I like sitting [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/fill_in_blank_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+sitting+in+the+sun.&type=2',
      'answer', 'in the sun',
      'distractors', JSON_ARRAY('on the sun')
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'I enjoy [] on the sand.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/fill_in_blank_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+enjoy+walking+on+the+sand.&type=2',
      'answer', 'walking',
      'distractors', JSON_ARRAY('walk')
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'What [] you do at the beach?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/fill_in_blank_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+can+you+do+at+the+beach%3F&type=2',
      'answer', 'can',
      'distractors', JSON_ARRAY('can''t')
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'I can swim [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/fill_in_blank_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+can+swim+in+the+sea.&type=2',
      'answer', 'in the sea',
      'distractors', JSON_ARRAY('at the sea')
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'What can you see []?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/fill_in_blank_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+can+you+see+at+the+beach%3F&type=2',
      'answer', 'at the beach',
      'distractors', JSON_ARRAY('on the beach')
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'I [] a jellyfish in the sea!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/fill_in_blank_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+can+see+a+jellyfish+in+the+sea%21&type=2',
      'answer', 'can see',
      'distractors', JSON_ARRAY('can''t see')
    )
  )
),
 'Fill in Blank: At the Beach', @part_at_the_beach);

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
  'title', 'Re-order Sentence: Adverbs of places + can ("What" form) (Challenge 2)',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'I enjoy taking photos in a boat.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/re_order_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+enjoy+taking+photos+in+a+boat.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'She likes walking at the beach.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/re_order_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+likes+walking+at+the+beach.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'They enjoy playing in the sun.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/re_order_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+enjoy+playing+in+the+sun.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'He enjoys running on the sand.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/re_order_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+enjoys+running+on+the+sand.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'They can have fun in the sea.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/re_order_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+can+have+fun+in+the+sea.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'What can you do at the beach?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/re_order_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+can+you+do+at+the+beach%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'They can see a jellyfish.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/re_order_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+can+see+a+jellyfish.&type=2'
    )
  )
),
 'Re-order Sentence: Adverbs of places + can ("What" form) (Challenge 2)', @part_at_the_beach);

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
  'title', 'Speaking Sentence: At the Beach',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'I like swimming in the sea.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/speaking_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+swimming+in+the+sea.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'I like having fun on the sand.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/speaking_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+having+fun+on+the+sand.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'I enjoy fishing in a boat.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/speaking_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+enjoy+fishing+in+a+boat.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'I enjoy walking on the sand.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/speaking_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+enjoy+walking+on+the+sand.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'I like looking at the shells.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/speaking_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+looking+at+the+shells.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'I can run on the sand.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/AtTheBeach/speaking_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+can+run+on+the+sand.&type=2'
    )
  )
),
 'Speaking Sentence: At the Beach', @part_at_the_beach);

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
  'title', 'Conversation: At the Beach',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'question', JSON_OBJECT('type', 'question', 'text', 'What can you do at the beach?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+can+you+do+at+the+beach%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'I can swim.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+can+swim.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'She can swim.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+can+swim.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 2,
      'question', JSON_OBJECT('type', 'question', 'text', 'I can see a shell.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+can+see+a+shell.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'What can you see at the beach?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+can+you+see+at+the+beach%3F&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'What do you like doing at the beach?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+do+you+like+doing+at+the+beach%3F&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 3,
      'question', JSON_OBJECT('type', 'question', 'text', 'What can you do in the sea?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+can+you+do+in+the+sea%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'I can swim in the sea.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+can+swim+in+the+sea.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'I can''t fish in the sea.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+can%27t+fish+in+the+sea.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 4,
      'question', JSON_OBJECT('type', 'question', 'text', 'I can fish in a boat.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+can+fish+in+a+boat.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'What can you do in a boat?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+can+you+do+in+a+boat%3F&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'What can you do on the sand?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+can+you+do+on+the+sand%3F&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 5,
      'question', JSON_OBJECT('type', 'question', 'text', 'What can you see at the beach?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+can+you+see+at+the+beach%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'I can see some shells.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+can+see+some+shells.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'I like shells.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+shells.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 6,
      'question', JSON_OBJECT('type', 'question', 'text', 'What do you like doing at the beach?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+do+you+like+doing+at+the+beach%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'I like taking photos in the sun.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+taking+photos+in+the+sun.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'He enjoys playing at the beach.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+enjoys+playing+at+the+beach.&type=2', 'is_correct', FALSE)
      )
    )
  )
),
 'Conversation: At the Beach', @part_at_the_beach);