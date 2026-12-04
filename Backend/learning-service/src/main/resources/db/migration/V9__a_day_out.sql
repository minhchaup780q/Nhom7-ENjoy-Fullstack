-- ============================================================
-- SAMPLE DATA FOR enjoy_learning_db
-- Topic: A day out (tạo mới)
-- 1 part duy nhất: A day out
-- 11 vocab + session 1..5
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
-- 1. TOPIC: A day out (tạo mới)
-- ------------------------------------------------------------
INSERT INTO `topics`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `description`, `order_index`, `thumbnail_url`, `title`, `level_id`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'A day out', 9,
 'https://example.com/placeholder-a-day-out-thumbnail.webp',
 'A day out', @level_pre_a1);

SET @topic_a_day_out := LAST_INSERT_ID();

SELECT @topic_a_day_out AS topic_a_day_out_id;

-- ------------------------------------------------------------
-- 2. PART: A day out
-- ------------------------------------------------------------
INSERT INTO `parts`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `title`, `topic_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1, 'A day out', @topic_a_day_out);

SET @part_a_day_out := LAST_INSERT_ID();

SELECT @part_a_day_out AS part_a_day_out_id;

-- ------------------------------------------------------------
-- 3. VOCABULARIES (11 từ)
-- ------------------------------------------------------------

-- tree
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=tree&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/tree.webp',
 'cái cây', 'tree');
SET @v_tree := LAST_INSERT_ID();

-- park
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=park&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/park.webp',
 'công viên', 'park');
SET @v_park := LAST_INSERT_ID();

-- garden
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=garden&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/garden.webp',
 'khu vườn', 'garden');
SET @v_garden := LAST_INSERT_ID();

-- flower
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=flower&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/flower.webp',
 'bông hoa', 'flower');
SET @v_flower := LAST_INSERT_ID();

-- train
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=train&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/train.webp',
 'tàu hỏa', 'train');
SET @v_train := LAST_INSERT_ID();

-- bus
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=bus&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/bus.webp',
 'xe buýt', 'bus');
SET @v_bus := LAST_INSERT_ID();

-- bus stop
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=bus+stop&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/bus_stop.webp',
 'trạm xe buýt', 'bus stop');
SET @v_bus_stop := LAST_INSERT_ID();

-- motorbike
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=motorbike&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/motorbike.webp',
 'xe máy', 'motorbike');
SET @v_motorbike := LAST_INSERT_ID();

-- lorry
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=lorry&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/lorry.webp',
 'xe tải', 'lorry');
SET @v_lorry := LAST_INSERT_ID();

-- shop
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=shop&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/shop.webp',
 'cửa hàng', 'shop');
SET @v_shop := LAST_INSERT_ID();

-- car
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=car&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/car.webp',
 'xe ô tô', 'car');
SET @v_car := LAST_INSERT_ID();

-- ------------------------------------------------------------
-- 4. PART_VOCABULARIES (nối part A day out với 11 vocab)
-- ------------------------------------------------------------
INSERT INTO `part_vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `part_id`, `vocabulary_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1,  @part_a_day_out, @v_tree),
(NOW(), 1, 0, NOW(), 1, 2,  @part_a_day_out, @v_park),
(NOW(), 1, 0, NOW(), 1, 3,  @part_a_day_out, @v_garden),
(NOW(), 1, 0, NOW(), 1, 4,  @part_a_day_out, @v_flower),
(NOW(), 1, 0, NOW(), 1, 5,  @part_a_day_out, @v_train),
(NOW(), 1, 0, NOW(), 1, 6,  @part_a_day_out, @v_bus),
(NOW(), 1, 0, NOW(), 1, 7,  @part_a_day_out, @v_bus_stop),
(NOW(), 1, 0, NOW(), 1, 8,  @part_a_day_out, @v_motorbike),
(NOW(), 1, 0, NOW(), 1, 9,  @part_a_day_out, @v_lorry),
(NOW(), 1, 0, NOW(), 1, 10, @part_a_day_out, @v_shop),
(NOW(), 1, 0, NOW(), 1, 11, @part_a_day_out, @v_car);

-- ------------------------------------------------------------
-- 5. SESSIONS (5 vòng)
-- ------------------------------------------------------------

-- Vòng 1: FLASHCARD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Flashcard a day out vocabulary', 'FLASHCARD', 1, NULL,
 'Flashcard: A day out', @part_a_day_out);

-- Vòng 2: MATCH_WORD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Match word a day out vocabulary', 'MATCH_WORD', 2, NULL,
 'Match Word: A day out', @part_a_day_out);

-- Vòng 3: SPEAKING
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Speaking a day out vocabulary', 'SPEAKING', 3, NULL,
 'Speaking: A day out', @part_a_day_out);

-- Vòng 4: RE_ORDER
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Re-order a day out vocabulary', 'RE_ORDER', 4, NULL,
 'Re-order: A day out', @part_a_day_out);

-- Vòng 5: DRAG_DROP
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Drag drop a day out vocabulary', 'DRAG_DROP', 5,
 JSON_OBJECT(
  'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/drag_drop_adayout.webp',
  'audio_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/drag_drop_a_day_out.mp3',
  'coordinates', JSON_ARRAY(
    JSON_OBJECT('word','flower',   'x',0.8522,'y',0.7627,'width',0.1388,'height',0.0638),
    JSON_OBJECT('word','garden',   'x',0.8267,'y',0.5752,'width',0.1388,'height',0.0638),
    JSON_OBJECT('word','car',      'x',0.6168,'y',0.6859,'width',0.1388,'height',0.0638),
    JSON_OBJECT('word','motorbike','x',0.6528,'y',0.4834,'width',0.1388,'height',0.0638),
    JSON_OBJECT('word','bus',      'x',0.3905,'y',0.3858,'width',0.1388,'height',0.0638),
    JSON_OBJECT('word','bus stop', 'x',0.2626,'y',0.4085,'width',0.1388,'height',0.0638),
    JSON_OBJECT('word','lorry',    'x',0.0830,'y',0.4121,'width',0.1388,'height',0.0638),
    JSON_OBJECT('word','park',     'x',0.0605,'y',0.2678,'width',0.1388,'height',0.0638),
    JSON_OBJECT('word','shop',     'x',0.3093,'y',0.3015,'width',0.1388,'height',0.0638)
  )
),
 'Drag Drop: A day out', @part_a_day_out);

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
  'title', 'Grammar: There is / There are',
  'blocks', JSON_ARRAY(
    JSON_OBJECT('order', 1,  'type', 'TEXT_SPEECH', 'text', 'Let''s learn grammar!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let''s+learn+grammar!&type=2'),
    JSON_OBJECT('order', 2,  'type', 'EXPLANATION', 'text', 'We use "There is" / "There isn''t" / "Is there" when we talk about the existence of ONE thing.'),
    JSON_OBJECT('order', 3,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/grammar_1.webp'),
    JSON_OBJECT('order', 4,  'type', 'EXPLANATION', 'text', '(+): Andy sees one train at the station. Andy says: "There is a train."'),
    JSON_OBJECT('order', 5,  'type', 'EXPLANATION', 'text', '(-): Andy looks at the tracks, but there is no train. Andy says: "There isn''t a train."'),
    JSON_OBJECT('order', 6,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/grammar_2.webp'),
    JSON_OBJECT('order', 7,  'type', 'EXPLANATION', 'text', '(?): Summer wants to know if the park has a lorry or not. She asks Andy: "Is there a lorry?"'),
    JSON_OBJECT('order', 8,  'type', 'EXPLANATION', 'text', 'Case 1: Andy sees a lorry, so he answers: "Yes, there is."'),
    JSON_OBJECT('order', 9,  'type', 'EXPLANATION', 'text', 'Case 2: Andy doesn''t see a lorry, so he answers: "No, there isn''t."'),
    JSON_OBJECT('order', 10, 'type', 'TEXT_SPEECH', 'text', 'Quick check! Look and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Look+and+choose+the+correct+answer:&type=2'),
    JSON_OBJECT('order', 11, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/grammar_3.webp'),
    JSON_OBJECT('order', 12, 'type', 'QUESTION',    'text', '[] a motorbike.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+is+a+motorbike.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','There is','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','There are','is_correct',FALSE))),
    JSON_OBJECT('order', 13, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/grammar_4.webp'),
    JSON_OBJECT('order', 14, 'type', 'QUESTION',    'text', 'There [] a small tree.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+isn%27t+a+small+tree.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','isn''t','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','aren''t','is_correct',FALSE))),
    JSON_OBJECT('order', 15, 'type', 'TEXT_SPEECH', 'text', 'Next, for plural nouns!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Next,+for+plural+nouns!&type=2'),
    JSON_OBJECT('order', 16, 'type', 'EXPLANATION', 'text', 'We use "There are" / "There aren''t" / "Are there" when we talk about the existence of two or more things.'),
    JSON_OBJECT('order', 17, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/grammar_5.webp'),
    JSON_OBJECT('order', 18, 'type', 'EXPLANATION', 'text', '(+): Cassie sees many buses at the bus stop. Cassie says: "There are three buses."'),
    JSON_OBJECT('order', 19, 'type', 'EXPLANATION', 'text', '(-): Cassie sees no bus at the bus stop. Cassie says: "There aren''t any buses."'),
    JSON_OBJECT('order', 20, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/grammar_6.webp'),
    JSON_OBJECT('order', 21, 'type', 'EXPLANATION', 'text', '(?): Mymy wants to know if the park has animals or not. She asks: "Are there any animals?"'),
    JSON_OBJECT('order', 22, 'type', 'EXPLANATION', 'text', 'Case 1: Lula sees animals in the park, so she says: "Yes, there are."'),
    JSON_OBJECT('order', 23, 'type', 'EXPLANATION', 'text', 'Case 2: Lula doesn''t see animals in the park, so she says: "No, there aren''t."'),
    JSON_OBJECT('order', 24, 'type', 'TEXT_SPEECH', 'text', 'Remember, we add "any" in negative sentences and questions, before nouns.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Remember,+we+add+any+in+negative+sentences+and+questions,+before+nouns.&type=2'),
    JSON_OBJECT('order', 25, 'type', 'TEXT_SPEECH', 'text', 'Quick check! Look and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Look+and+choose+the+correct+answer:&type=2'),
    JSON_OBJECT('order', 26, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/grammar_7.webp'),
    JSON_OBJECT('order', 27, 'type', 'QUESTION',    'text', 'Are there [] cars? - Yes, there are.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+cars?+-+Yes,+there+are.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','any','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','a','is_correct',FALSE))),
    JSON_OBJECT('order', 28, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/grammar_8.webp'),
    JSON_OBJECT('order', 29, 'type', 'QUESTION',    'text', '[] three cars.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+are+three+cars.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','There are','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','There is','is_correct',FALSE)))
  )
),
 'Grammar: There is / There are', @part_a_day_out);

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
  'title', 'Fill in Blank: There is / There are',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'There is [] park.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/fill_in_blank_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+is+a+park.&type=2',
      'answer', 'a',
      'distractors', JSON_ARRAY('an', 'the')
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'There [] big flowers.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/fill_in_blank_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+are+big+flowers.&type=2',
      'answer', 'are',
      'distractors', JSON_ARRAY('is', 'isn''t')
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'There [] any animals.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/fill_in_blank_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+aren%27t+any+animals.&type=2',
      'answer', 'aren''t',
      'distractors', JSON_ARRAY('are', 'isn''t')
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', '[] any trees? - Yes, there are green trees.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/fill_in_blank_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+trees%3F+-+Yes%2C+there+are+green+trees.&type=2',
      'answer', 'Are there',
      'distractors', JSON_ARRAY('Is there', 'There are')
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', '[] a lorry? - No, there isn''t.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/fill_in_blank_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+lorry%3F+-+No%2C+there+isn%27t.&type=2',
      'answer', 'Is there',
      'distractors', JSON_ARRAY('Are there', 'Is this')
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Are there any cars? - Yes, [] three cars.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/fill_in_blank_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+cars%3F+-+Yes%2C+there+are+three+cars.&type=2',
      'answer', 'there are',
      'distractors', JSON_ARRAY('there is', 'this is')
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'Is there a shop? - Yes, [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/fill_in_blank_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+shop%3F+-+Yes%2C+there+is.&type=2',
      'answer', 'there is',
      'distractors', JSON_ARRAY('there are', 'there')
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'Are there [] cars? - No, there aren''t.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/fill_in_blank_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+cars%3F+-+No%2C+there+aren%27t.&type=2',
      'answer', 'any',
      'distractors', JSON_ARRAY('a', 'the')
    )
  )
),
 'Fill in Blank: There is / There are', @part_a_day_out);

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
  'title', 'Re-order Sentence: There is / There are',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'There is a park.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/re_order_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+is+a+park.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'There are big flowers.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/re_order_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+are+big+flowers.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'There aren''t any animals.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/re_order_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+aren%27t+any+animals.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Are there any trees? - Yes, there are green trees.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/re_order_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+trees%3F+-+Yes%2C+there+are+green+trees.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Is there a lorry? - No, there isn''t.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/re_order_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+lorry%3F+-+No%2C+there+isn%27t.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Are there any cars? - Yes, there are three cars.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/re_order_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+cars%3F+-+Yes%2C+there+are+three+cars.&type=2'
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'Is there a shop? - Yes, there is.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/re_order_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+shop%3F+-+Yes%2C+there+is.&type=2'
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'Are there any cars? - No, there aren''t.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/re_order_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+cars%3F+-+No%2C+there+aren%27t.&type=2'
    )
  )
),
 'Re-order Sentence: There is / There are', @part_a_day_out);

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
  'title', 'Speaking Sentence: A Day Out',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'There isn''t a train.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/speaking_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+isn%27t+a+train.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'There aren''t any flowers.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/speaking_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+aren%27t+any+flowers.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Is there a park?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/speaking_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+park%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Are there any lorries?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/speaking_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+lorries%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'There are four buses.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/speaking_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+are+four+buses.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'There is a small bus stop.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/ADayOut/speaking_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=There+is+a+small+bus+stop.&type=2'
    )
  )
),
 'Speaking Sentence: A Day Out', @part_a_day_out);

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
  'title', 'Conversation: There is / There are',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'question', JSON_OBJECT('type', 'question', 'text', 'Is there a train?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+train%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, there is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+there+is.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, there isn''t a bus.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+there+isn%27t+a+bus.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 2,
      'question', JSON_OBJECT('type', 'question', 'text', 'Is there a yellow bus?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+yellow+bus%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'No, there isn''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+there+isn%27t.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, there is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+there+is.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 3,
      'question', JSON_OBJECT('type', 'question', 'text', 'Is there a garden in your house?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+there+a+garden+in+your+house%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, there is a big garden.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+there+is+a+big+garden.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, there is a park.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+there+is+a+park.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 4,
      'question', JSON_OBJECT('type', 'question', 'text', 'Are there any lorries?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+lorries%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'No, there aren''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+there+aren%27t.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, there isn''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+there+isn%27t.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 5,
      'question', JSON_OBJECT('type', 'question', 'text', 'Are there any motorbikes?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+motorbikes%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, there are three motorbikes.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+there+are+three+motorbikes.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, there aren''t any motorbikes.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+there+aren%27t+any+motorbikes.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 6,
      'question', JSON_OBJECT('type', 'question', 'text', 'Are there any flowers in your garden?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+there+any+flowers+in+your+garden%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, there are!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+there+are%21&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, this is a garden!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+this+is+a+garden%21&type=2', 'is_correct', FALSE)
      )
    )
  )
),
 'Conversation: There is / There are', @part_a_day_out);