-- ============================================================
-- SAMPLE DATA FOR enjoy_learning_db
-- Topic: Things in the house (tạo mới)
-- 1 part duy nhất: Things in the house
-- 12 vocab + session 1..4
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
-- 1. TOPIC: Things in the house (tạo mới)
-- ------------------------------------------------------------
INSERT INTO `topics`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `description`, `order_index`, `thumbnail_url`, `title`, `level_id`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'Things in the house', 12,
 'https://example.com/placeholder-things-in-the-house-thumbnail.webp',
 'Things in the house', @level_pre_a1);

SET @topic_things_house := LAST_INSERT_ID();

SELECT @topic_things_house AS topic_things_house_id;

-- ------------------------------------------------------------
-- 2. PART: Things in the house
-- ------------------------------------------------------------
INSERT INTO `parts`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `title`, `topic_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1, 'Things in the house', @topic_things_house);

SET @part_things_house := LAST_INSERT_ID();

SELECT @part_things_house AS part_things_house_id;

-- ------------------------------------------------------------
-- 3. VOCABULARIES (12 từ)
-- ------------------------------------------------------------

-- armchair
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=armchair&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/armchair.webp',
 'ghế bành', 'armchair');
SET @v_armchair := LAST_INSERT_ID();

-- bed
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=bed&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/bed.webp',
 'cái giường', 'bed');
SET @v_bed := LAST_INSERT_ID();

-- clock
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=clock&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/clock.webp',
 'đồng hồ', 'clock');
SET @v_clock := LAST_INSERT_ID();

-- floor
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=floor&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/floor.webp',
 'sàn nhà', 'floor');
SET @v_floor := LAST_INSERT_ID();

-- hat
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=hat&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/hat.webp',
 'cái mũ', 'hat');
SET @v_hat := LAST_INSERT_ID();

-- lamp
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=lamp&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/lamp.webp',
 'đèn ngủ', 'lamp');
SET @v_lamp := LAST_INSERT_ID();

-- mirror
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=mirror&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/mirror.webp',
 'cái gương', 'mirror');
SET @v_mirror := LAST_INSERT_ID();

-- painting
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=painting&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/painting.webp',
 'bức tranh', 'painting');
SET @v_painting := LAST_INSERT_ID();

-- phone
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=phone&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/phone.webp',
 'điện thoại', 'phone');
SET @v_phone := LAST_INSERT_ID();

-- radio
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=radio&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/radio.webp',
 'cái đài', 'radio');
SET @v_radio := LAST_INSERT_ID();

-- rug
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=rug&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/rug.webp',
 'thảm trải sàn', 'rug');
SET @v_rug := LAST_INSERT_ID();

-- sofa
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=sofa&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/sofa.webp',
 'ghế sofa', 'sofa');
SET @v_sofa := LAST_INSERT_ID();

-- ------------------------------------------------------------
-- 4. PART_VOCABULARIES (nối part Things in the house với 12 vocab)
-- ------------------------------------------------------------
INSERT INTO `part_vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `part_id`, `vocabulary_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1,  @part_things_house, @v_armchair),
(NOW(), 1, 0, NOW(), 1, 2,  @part_things_house, @v_bed),
(NOW(), 1, 0, NOW(), 1, 3,  @part_things_house, @v_clock),
(NOW(), 1, 0, NOW(), 1, 4,  @part_things_house, @v_floor),
(NOW(), 1, 0, NOW(), 1, 5,  @part_things_house, @v_hat),
(NOW(), 1, 0, NOW(), 1, 6,  @part_things_house, @v_lamp),
(NOW(), 1, 0, NOW(), 1, 7,  @part_things_house, @v_mirror),
(NOW(), 1, 0, NOW(), 1, 8,  @part_things_house, @v_painting),
(NOW(), 1, 0, NOW(), 1, 9,  @part_things_house, @v_phone),
(NOW(), 1, 0, NOW(), 1, 10, @part_things_house, @v_radio),
(NOW(), 1, 0, NOW(), 1, 11, @part_things_house, @v_rug),
(NOW(), 1, 0, NOW(), 1, 12, @part_things_house, @v_sofa);

-- ------------------------------------------------------------
-- 5. SESSIONS (4 vòng, payload NULL)
-- ------------------------------------------------------------

-- Vòng 1: FLASHCARD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Flashcard things in the house vocabulary', 'FLASHCARD', 1, NULL,
 'Flashcard: Things in the house', @part_things_house);

-- Vòng 2: MATCH_WORD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Match word things in the house vocabulary', 'MATCH_WORD', 2, NULL,
 'Match Word: Things in the house', @part_things_house);

-- Vòng 3: SPEAKING
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Speaking things in the house vocabulary', 'SPEAKING', 3, NULL,
 'Speaking: Things in the house', @part_things_house);

-- Vòng 4: RE_ORDER
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Re-order things in the house vocabulary', 'RE_ORDER', 4, NULL,
 'Re-order: Things in the house', @part_things_house);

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
    JSON_OBJECT('order', 3,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/grammar_1.webp'),
    JSON_OBJECT('order', 4,  'type', 'EXPLANATION', 'text', 'For singular nouns'),
    JSON_OBJECT('order', 5,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/grammar_2.webp'),
    JSON_OBJECT('order', 6,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/grammar_3.webp'),
    JSON_OBJECT('order', 7,  'type', 'EXPLANATION', 'text', 'For plural nouns'),
    JSON_OBJECT('order', 8,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/grammar_4.webp'),
    JSON_OBJECT('order', 9,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/grammar_5.webp'),
    JSON_OBJECT('order', 10, 'type', 'TEXT_SPEECH', 'text', 'Note this!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Note+this!&type=2'),
    JSON_OBJECT('order', 11, 'type', 'EXPLANATION', 'text', 'When we use two places in one sentence: The smaller/closer location comes first, the bigger/further location comes second.'),
    JSON_OBJECT('order', 12, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/grammar_6.webp'),
    JSON_OBJECT('order', 13, 'type', 'EXPLANATION', 'text', 'table = smaller location, living room = bigger location'),
    JSON_OBJECT('order', 14, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/grammar_7.webp'),
    JSON_OBJECT('order', 15, 'type', 'EXPLANATION', 'text', 'wall = closer location, sofa = further location'),
    JSON_OBJECT('order', 16, 'type', 'TEXT_SPEECH', 'text', 'Quick check! Look and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Look+and+choose+the+correct+answer:&type=2'),
    JSON_OBJECT('order', 17, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/grammar_8.webp'),
    JSON_OBJECT('order', 18, 'type', 'QUESTION',    'text', 'There [] a lamp [] the sofa and the armchair.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+is+a+lamp+between+the+sofa+and+the+armchair.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','is - between','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','are - between','is_correct',FALSE))),
    JSON_OBJECT('order', 19, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/grammar_9.webp'),
    JSON_OBJECT('order', 20, 'type', 'QUESTION',    'text', 'There [] two paintings [] the bed.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+are+two+paintings+in+front+of+the+bed.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','are - in front of','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','aren''t - in front of','is_correct',FALSE))),
    JSON_OBJECT('order', 21, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/grammar_10.webp'),
    JSON_OBJECT('order', 22, 'type', 'QUESTION',    'text', '[] there a chair [] the desk? - Yes, there is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+chair+behind+the+desk?+-+Yes,+there+is.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Is - behind','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','Isn''t - behind','is_correct',FALSE)))
  )
),
 'Grammar: There is / There are + Prepositions', @part_things_house);

-- ============================================================
-- SESSION 7: FILL_IN_BLANK  (order_index = 7)
--   ⚠️ Items 7, 8 có `answer` là mảng (2 blanks)
-- ============================================================
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 NULL, 'FILL_IN_BLANK', 7,
 JSON_OBJECT(
  'title', 'Fill in Blank: Prepositions of Place',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'There is a lamp [] the painting.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/fill_in_blank_part2_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+is+a+lamp+in+front+of+the+painting.&type=2',
      'answer', 'in front of',
      'distractors', JSON_ARRAY('behind')
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'There is a phone [] the clock and the radio.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/fill_in_blank_part2_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+is+a+phone+between+the+clock+and+the+radio.&type=2',
      'answer', 'between',
      'distractors', JSON_ARRAY('behind')
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'There isn''t a painting [] the bed.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/fill_in_blank_part2_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+isn%27t+a+painting+in+front+of+the+bed.&type=2',
      'answer', 'in front of',
      'distractors', JSON_ARRAY('behind')
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Is there a rug [] the sofa? - Yes, there is.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/fill_in_blank_part2_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+rug+in+front+of+the+sofa%3F+-+Yes%2C+there+is.&type=2',
      'answer', 'in front of',
      'distractors', JSON_ARRAY('on')
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'There''s a clock [] the bed and the armchair.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/fill_in_blank_part2_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There%27s+a+clock+between+the+bed+and+the+armchair.&type=2',
      'answer', 'between',
      'distractors', JSON_ARRAY('in')
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'There is a mirror [] the wall [] the bed.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/fill_in_blank_part2_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+is+a+mirror+on+the+wall+next+to+the+bed.&type=2',
      'answer', JSON_ARRAY('on', 'next to'),
      'distractors', JSON_ARRAY('between')
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', '[] a lamp [] the chair? - Yes, there is.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/fill_in_blank_part2_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+lamp+behind+the+chair%3F+-+Yes%2C+there+is.&type=2',
      'answer', JSON_ARRAY('Is there', 'behind'),
      'distractors', JSON_ARRAY('Are there')
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'Are there any chairs [] the table [] the dining room? - No, there aren’t.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/fill_in_blank_part2_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+chairs+on+the+table+in+the+dining+room%3F+-+No%2C+there+aren%E2%80%99t.&type=2',
      'answer', JSON_ARRAY('on', 'in'),
      'distractors', JSON_ARRAY('between')
    )
  )
),
 'Fill in Blank: Prepositions of Place', @part_things_house);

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
  'title', 'Re-order Sentence: there is/are (review) (Challenge 2)',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'There''s a clock on the wall behind the desk.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/re_order_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There%27s+a+clock+on+the+wall+behind+the+desk.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'There''s a lamp between the bed and the armchair.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/re_order_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There%27s+a+lamp+between+the+bed+and+the+armchair.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Is there a mirror behind the sofa?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/re_order_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+mirror+behind+the+sofa%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'There''s a teddy bear in front of the armchair.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/re_order_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There%27s+a+teddy+bear+in+front+of+the+armchair.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'There''s a painting on the wall next to the bath.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/re_order_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There%27s+a+painting+on+the+wall+next+to+the+bath.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Are there any tables between the sofa and the bed?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/re_order_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+tables+between+the+sofa+and+the+bed%3F&type=2'
    )
  )
),
 'Re-order Sentence: there is/are (review) (Challenge 2)', @part_things_house);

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
  'title', 'Speaking Sentence: Things in the House',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'There''s a lamp between the sofa and the chair.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/speaking_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There%27s+a+lamp+between+the+sofa+and+the+chair.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'There''s a clock on the wall behind the sofa.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/speaking_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There%27s+a+clock+on+the+wall+behind+the+sofa.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Are there any paintings in the bedroom?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/speaking_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+paintings+in+the+bedroom%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'There are two paintings in front of the bed.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/speaking_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+are+two+paintings+in+front+of+the+bed.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'There''s a rug on the floor next to the door.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/speaking_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There%27s+a+rug+on+the+floor+next+to+the+door.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Is there a bath in the bedroom?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ThingsInTheHouse/speaking_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+bath+in+the+bedroom%3F&type=2'
    )
  )
),
 'Speaking Sentence: Things in the House', @part_things_house);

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
  'title', 'Conversation: Things in the House',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'question', JSON_OBJECT('type', 'question', 'text', 'Is there a clock on the wall behind the sofa?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+clock+on+the+wall+behind+the+sofa%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, there is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+there+is.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, there are.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+there+are.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 2,
      'question', JSON_OBJECT('type', 'question', 'text', 'Yes, there is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+there+is.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Is there a lamp between the armchair and the bed?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+lamp+between+the+armchair+and+the+bed%3F&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Are there any lamps between the armchair and the bed?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+lamps+between+the+armchair+and+the+bed%3F&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 3,
      'question', JSON_OBJECT('type', 'question', 'text', 'Are there any paintings in the hall?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+paintings+in+the+hall%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'No, there aren''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+there+aren%27t.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, there isn''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+there+isn%27t.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 4,
      'question', JSON_OBJECT('type', 'question', 'text', 'Is there a rug in front of the bath?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+rug+in+front+of+the+bath%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, there is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+there+is.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, there are.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+there+are.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 5,
      'question', JSON_OBJECT('type', 'question', 'text', 'No, there aren''t. There are two armchairs.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+there+aren%27t.+There+are+two+armchairs.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Are there any sofas in the living room?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+sofas+in+the+living+room%3F&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Is there a sofa in the living room?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+sofa+in+the+living+room%3F&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 6,
      'question', JSON_OBJECT('type', 'question', 'text', 'Yes, there is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+there+is.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Is there a radio in the kitchen?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+radio+in+the+kitchen%3F&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Are there any radios in the kitchen?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+radios+in+the+kitchen%3F&type=2', 'is_correct', FALSE)
      )
    )
  )
),
 'Conversation: Things in the House', @part_things_house);