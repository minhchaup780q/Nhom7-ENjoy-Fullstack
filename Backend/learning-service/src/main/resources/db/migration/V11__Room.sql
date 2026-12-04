-- ============================================================
-- SAMPLE DATA FOR enjoy_learning_db
-- Topic: Room (tạo mới)
-- 1 part duy nhất: Room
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
-- 1. TOPIC: Room (tạo mới)
-- ------------------------------------------------------------
INSERT INTO `topics`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `description`, `order_index`, `thumbnail_url`, `title`, `level_id`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'Rooms and actions', 11,
 'https://example.com/placeholder-room-thumbnail.webp',
 'Room', @level_pre_a1);

SET @topic_room := LAST_INSERT_ID();

SELECT @topic_room AS topic_room_id;

-- ------------------------------------------------------------
-- 2. PART: Room
-- ------------------------------------------------------------
INSERT INTO `parts`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `title`, `topic_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1, 'Room', @topic_room);

SET @part_room := LAST_INSERT_ID();

SELECT @part_room AS part_room_id;

-- ------------------------------------------------------------
-- 3. VOCABULARIES (12 từ)
-- ------------------------------------------------------------

-- bedroom
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=bedroom&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/bedroom.webp',
 'phòng ngủ', 'bedroom');
SET @v_bedroom := LAST_INSERT_ID();

-- living room
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=living+room&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/living_room.webp',
 'phòng khách', 'living room');
SET @v_living_room := LAST_INSERT_ID();

-- bathroom
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=bathroom&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/bathroom.webp',
 'phòng tắm', 'bathroom');
SET @v_bathroom := LAST_INSERT_ID();

-- kitchen
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=kitchen&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/kitchen.webp',
 'nhà bếp', 'kitchen');
SET @v_kitchen := LAST_INSERT_ID();

-- dining room
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=dining+room&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/dining_room.webp',
 'phòng ăn', 'dining room');
SET @v_dining_room := LAST_INSERT_ID();

-- hall
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=hall&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/hall.webp',
 'hành lang', 'hall');
SET @v_hall := LAST_INSERT_ID();

-- cook
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=cook&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/cook.webp',
 'nấu ăn', 'cook');
SET @v_cook := LAST_INSERT_ID();

-- take a bath
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=take+a+bath&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/take_a_bath.webp',
 'tắm bồn', 'take a bath');
SET @v_take_a_bath := LAST_INSERT_ID();

-- eat
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=eat&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/eat.webp',
 'ăn', 'eat');
SET @v_eat := LAST_INSERT_ID();

-- sleep
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=sleep&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/sleep.webp',
 'ngủ', 'sleep');
SET @v_sleep := LAST_INSERT_ID();

-- play
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=play&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/play.webp',
 'chơi', 'play');
SET @v_play := LAST_INSERT_ID();

-- watch TV
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=watch+TV&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/watch_TV.webp',
 'xem TV', 'watch TV');
SET @v_watch_tv := LAST_INSERT_ID();

-- ------------------------------------------------------------
-- 4. PART_VOCABULARIES (nối part Room với 12 vocab)
-- ------------------------------------------------------------
INSERT INTO `part_vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `part_id`, `vocabulary_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1,  @part_room, @v_bedroom),
(NOW(), 1, 0, NOW(), 1, 2,  @part_room, @v_living_room),
(NOW(), 1, 0, NOW(), 1, 3,  @part_room, @v_bathroom),
(NOW(), 1, 0, NOW(), 1, 4,  @part_room, @v_kitchen),
(NOW(), 1, 0, NOW(), 1, 5,  @part_room, @v_dining_room),
(NOW(), 1, 0, NOW(), 1, 6,  @part_room, @v_hall),
(NOW(), 1, 0, NOW(), 1, 7,  @part_room, @v_cook),
(NOW(), 1, 0, NOW(), 1, 8,  @part_room, @v_take_a_bath),
(NOW(), 1, 0, NOW(), 1, 9,  @part_room, @v_eat),
(NOW(), 1, 0, NOW(), 1, 10, @part_room, @v_sleep),
(NOW(), 1, 0, NOW(), 1, 11, @part_room, @v_play),
(NOW(), 1, 0, NOW(), 1, 12, @part_room, @v_watch_tv);

-- ------------------------------------------------------------
-- 5. SESSIONS (5 vòng)
-- ------------------------------------------------------------

-- Vòng 1: FLASHCARD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Flashcard room vocabulary', 'FLASHCARD', 1, NULL,
 'Flashcard: Room', @part_room);

-- Vòng 2: MATCH_WORD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Match word room vocabulary', 'MATCH_WORD', 2, NULL,
 'Match Word: Room', @part_room);

-- Vòng 3: SPEAKING
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Speaking room vocabulary', 'SPEAKING', 3, NULL,
 'Speaking: Room', @part_room);

-- Vòng 4: RE_ORDER
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Re-order room vocabulary', 'RE_ORDER', 4, NULL,
 'Re-order: Room', @part_room);

-- Vòng 5: DRAG_DROP
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Drag drop room vocabulary', 'DRAG_DROP', 5,
 JSON_OBJECT(
  'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/drag_drop_animal.webp',
  'audio_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/drag_drop_room.mp3',
  'coordinates', JSON_ARRAY(
    JSON_OBJECT('word','sleep',       'x',0.118, 'y',0.2454,'width',0.14,'height',0.0853),
    JSON_OBJECT('word','watch TV',    'x',0.2343,'y',0.3505,'width',0.14,'height',0.0853),
    JSON_OBJECT('word','take a bath', 'x',0.373, 'y',0.2118,'width',0.14,'height',0.0853),
    JSON_OBJECT('word','play',        'x',0.1505,'y',0.7054,'width',0.14,'height',0.0853),
    JSON_OBJECT('word','eat',         'x',0.5343,'y',0.7212,'width',0.14,'height',0.0853),
    JSON_OBJECT('word','cook',        'x',0.698, 'y',0.6142,'width',0.14,'height',0.0853)
  )
),
 'Drag Drop: Room', @part_room);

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
  'title', 'Let''s + verb / Can I...? (permission)',
  'blocks', JSON_ARRAY(
    JSON_OBJECT('order', 1,  'type', 'TEXT_SPEECH', 'text', 'Let''s learn grammar!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let''s+learn+grammar!&type=2'),
    JSON_OBJECT('order', 2,  'type', 'EXPLANATION', 'text', 'We use "Let''s + Verb infinitive" to suggest doing something together.'),
    JSON_OBJECT('order', 3,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/grammar_1.webp'),
    JSON_OBJECT('order', 4,  'type', 'EXPLANATION', 'text', 'Max wants to go to the kitchen with Bin and Cassie. Max says: "Let''s go to the kitchen!"'),
    JSON_OBJECT('order', 5,  'type', 'EXPLANATION', 'text', 'Summer wants to open the door with Andy and Cassie. She says: "Let''s open the door!"'),
    JSON_OBJECT('order', 6,  'type', 'EXPLANATION', 'text', 'Andy wants all friends to help the Monster fix the house with him. He says: "Let''s help Monster!"'),
    JSON_OBJECT('order', 7,  'type', 'TEXT_SPEECH', 'text', 'Quick check! Look and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Look+and+choose+the+correct+answer:&type=2'),
    JSON_OBJECT('order', 8,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/grammar_2.webp'),
    JSON_OBJECT('order', 9,  'type', 'QUESTION',    'text', '[] go to the kitchen!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let''s+go+to+the+kitchen!&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Let''s','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','Let','is_correct',FALSE))),
    JSON_OBJECT('order', 10, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/grammar_3.webp'),
    JSON_OBJECT('order', 11, 'type', 'QUESTION',    'text', '[] play!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let''s+play!&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Let''s','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','Let','is_correct',FALSE))),
    JSON_OBJECT('order', 12, 'type', 'TEXT_SPEECH', 'text', 'Next, how to use "Can" for permission!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Next,+how+to+use+Can+for+permission!&type=2'),
    JSON_OBJECT('order', 13, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/grammar_4.webp'),
    JSON_OBJECT('order', 14, 'type', 'EXPLANATION', 'text', 'Bin wants to know if it''s okay that he sleeps in the room. He asks Lula: "Can I sleep here?"'),
    JSON_OBJECT('order', 15, 'type', 'EXPLANATION', 'text', 'If it is the bedroom, Lula answers: "Yes, you can."'),
    JSON_OBJECT('order', 16, 'type', 'EXPLANATION', 'text', 'If it is the kitchen, Lula answers: "No, you can''t."'),
    JSON_OBJECT('order', 17, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/grammar_5.webp'),
    JSON_OBJECT('order', 18, 'type', 'EXPLANATION', 'text', 'Randy wants to know if it''s okay that he watches TV in the room. He asks Mymy: "Can I watch TV here?"'),
    JSON_OBJECT('order', 19, 'type', 'EXPLANATION', 'text', 'If it is the living room, Mymy answers: "Yes, you can."'),
    JSON_OBJECT('order', 20, 'type', 'EXPLANATION', 'text', 'If it is the bathroom, Mymy answers: "No, you can''t."'),
    JSON_OBJECT('order', 21, 'type', 'TEXT_SPEECH', 'text', 'Quick check! Look and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Look+and+choose+the+correct+answer:&type=2'),
    JSON_OBJECT('order', 22, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/grammar_6.webp'),
    JSON_OBJECT('order', 23, 'type', 'QUESTION',    'text', '[] I take a bath in the living room? - No, you can''t!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+take+a+bath+in+the+living+room?+-+No,+you+can%27t!&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Can','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','Can''t','is_correct',FALSE))),
    JSON_OBJECT('order', 24, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/grammar_7.webp'),
    JSON_OBJECT('order', 25, 'type', 'QUESTION',    'text', '[] I sleep in the kitchen? - No, you can''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+sleep+in+the+kitchen?+-+No,+you+can%27t.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Can','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','Can''t','is_correct',FALSE)))
  )
),
 'Let''s + verb / Can I...? (permission)', @part_room);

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
  'title', 'Fill in Blank: Let''s / Can',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'You [] sleep in the bedroom.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/fill_in_blank_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=You+can+sleep+in+the+bedroom.&type=2',
      'answer', 'can',
      'distractors', JSON_ARRAY('can''t', 'let')
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'You [] take a bath in the bathroom.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/fill_in_blank_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=You+can+take+a+bath+in+the+bathroom.&type=2',
      'answer', 'can',
      'distractors', JSON_ARRAY('can''t', 'let')
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'You [] watch TV in the bathroom.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/fill_in_blank_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=You+can%27t+watch+TV+in+the+bathroom.&type=2',
      'answer', 'can''t',
      'distractors', JSON_ARRAY('can', 'let')
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'You [] watch TV in the living room.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/fill_in_blank_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=You+can+watch+TV+in+the+living+room.&type=2',
      'answer', 'can',
      'distractors', JSON_ARRAY('can''t', 'let''s')
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', '[] open the door!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/fill_in_blank_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let%27s+open+the+door%21&type=2',
      'answer', 'Let''s',
      'distractors', JSON_ARRAY('Let', 'Can')
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Monster, [] play!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/fill_in_blank_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Monster%2C+let%27s+play%21&type=2',
      'answer', 'let''s',
      'distractors', JSON_ARRAY('lets', 'let')
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', '[] we cook in the kitchen? - Yes, we can.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/fill_in_blank_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+we+cook+in+the+kitchen%3F+-+Yes%2C+we+can.&type=2',
      'answer', 'Can',
      'distractors', JSON_ARRAY('Can''t', 'Let')
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', '[] eat in the dining room!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/fill_in_blank_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let%27s+eat+in+the+dining+room%21&type=2',
      'answer', 'Let''s',
      'distractors', JSON_ARRAY('Let', 'Can''t')
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', '[] play in the bedroom!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/fill_in_blank_9.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let%27s+play+in+the+bedroom%21&type=2',
      'answer', 'Let''s',
      'distractors', JSON_ARRAY('Let', 'Can''t')
    ),
    JSON_OBJECT(
      'order', 10,
      'sentence', '[] we play in the hall? - Yes, you can.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/fill_in_blank_10.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+we+play+in+the+hall%3F+-+Yes%2C+you+can.&type=2',
      'answer', 'Can',
      'distractors', JSON_ARRAY('Let''s', 'Let')
    )
  )
),
 'Fill in Blank: Let''s / Can', @part_room);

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
  'title', 'Re-order Sentence: Rooms & Can / Let''s',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'You can sleep in the bedroom.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/re_order_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=You+can+sleep+in+the+bedroom.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'You can take a bath in the bathroom.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/re_order_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=You+can+take+a+bath+in+the+bathroom.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'You can''t watch TV in the bathroom.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/re_order_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=You+can%27t+watch+TV+in+the+bathroom.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'You can watch TV in the living room.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/re_order_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=You+can+watch+TV+in+the+living+room.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Let''s open the door!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/re_order_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let%27s+open+the+door%21&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Monster, let''s play!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/re_order_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Monster%2C+let%27s+play%21&type=2'
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'Can we cook in the kitchen? - Yes, we can.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/re_order_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+we+cook+in+the+kitchen%3F+-+Yes%2C+we+can.&type=2'
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'Let''s eat in the dining room!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/re_order_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let%27s+eat+in+the+dining+room%21&type=2'
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', 'Let''s play in the bedroom!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/re_order_9.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let%27s+play+in+the+bedroom%21&type=2'
    ),
    JSON_OBJECT(
      'order', 10,
      'sentence', 'Can we play in the hall? - Yes, you can.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/re_order_10.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+we+play+in+the+hall%3F+-+Yes%2C+you+can.&type=2'
    )
  )
),
 'Re-order Sentence: Rooms & Can / Let''s', @part_room);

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
  'title', 'Speaking Sentence: Rooms',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'Let''s watch TV!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/speaking_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let%27s+watch+TV%21&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'Can I play in the living room?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/speaking_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+play+in+the+living+room%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'You can eat in the dining room.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/speaking_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=You+can+eat+in+the+dining+room.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'You can cook in the kitchen.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/speaking_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=You+can+cook+in+the+kitchen.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Can I sleep in the bedroom?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/speaking_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+sleep+in+the+bedroom%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'You can take a bath.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Room/speaking_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=You+can+take+a+bath.&type=2'
    )
  )
),
 'Speaking Sentence: Rooms', @part_room);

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
  'title', 'Conversation: Let''s / Can',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'question', JSON_OBJECT('type', 'question', 'text', 'Can I watch TV in the bedroom?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+watch+TV+in+the+bedroom%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, you can.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+you+can.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, you can.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+you+can.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 2,
      'question', JSON_OBJECT('type', 'question', 'text', 'Can I sleep in the hall?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+sleep+in+the+hall%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'No, you can''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+you+can%27t.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, you can''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+you+can%27t.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 3,
      'question', JSON_OBJECT('type', 'question', 'text', 'Can I eat in the dining room?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+eat+in+the+dining+room%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, let''s eat!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+let%27s+eat%21&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, you can eat.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+you+can+eat.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 4,
      'question', JSON_OBJECT('type', 'question', 'text', 'Can I take a bath in the bathroom?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+take+a+bath+in+the+bathroom%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, you can.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+you+can.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, you can''t sleep.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+you+can%27t+sleep.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 5,
      'question', JSON_OBJECT('type', 'question', 'text', 'Can I play in the bedroom?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+play+in+the+bedroom%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, let''s play!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+let%27s+play%21&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'You can''t play in the bathroom.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=You+can%27t+play+in+the+bathroom.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 6,
      'question', JSON_OBJECT('type', 'question', 'text', 'Can I cook in the kitchen?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+cook+in+the+kitchen%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, let''s cook!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+let%27s+cook%21&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, let''s sleep!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+let%27s+sleep%21&type=2', 'is_correct', FALSE)
      )
    )
  )
),
 'Conversation: Let''s / Can', @part_room);