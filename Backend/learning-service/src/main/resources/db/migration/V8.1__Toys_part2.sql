-- ============================================================
-- SAMPLE DATA FOR enjoy_learning_db
-- Topic: Toys (đã tồn tại)
-- PART 2: Toys 2 (order_index = 2)
-- 12 vocab + session 1..4
--   FLASHCARD, MATCH_WORD, SPEAKING, RE_ORDER (không có DRAG_DROP)
-- Chạy chung session với file part 1 (topic + part 1 đã có)
-- Áp dụng AUTO_INCREMENT + LAST_INSERT_ID(), không gán ID cố định
-- ============================================================

USE `enjoy_learning_db`;

-- ------------------------------------------------------------
-- 0. LẤY LẠI topic_id CỦA TOYS (topic đã tồn tại)
-- ------------------------------------------------------------
SET @topic_toys := (
  SELECT id FROM topics WHERE title = 'Toys' LIMIT 1
);

SELECT @topic_toys AS topic_toys_id;

-- ------------------------------------------------------------
-- 1. TẠO PART 2: Toys 2
-- ------------------------------------------------------------
INSERT INTO `parts`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `title`, `topic_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 2, 'Toys 2', @topic_toys);

SET @part_toys_2 := LAST_INSERT_ID();

SELECT @part_toys_2 AS part_toys_2_id;

-- ------------------------------------------------------------
-- 2. VOCABULARIES (12 từ)
-- ------------------------------------------------------------

-- ship
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=ship&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/ship.webp',
 'tàu thủy', 'ship');
SET @v_ship := LAST_INSERT_ID();

-- computer
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=computer&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/computer.webp',
 'máy tính', 'computer');
SET @v_computer := LAST_INSERT_ID();

-- balloon
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=balloon&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/balloon.webp',
 'quả bóng bay', 'balloon');
SET @v_balloon := LAST_INSERT_ID();

-- keyboard
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=keyboard&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/keyboard.webp',
 'bàn phím', 'keyboard');
SET @v_keyboard := LAST_INSERT_ID();

-- mouse
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=mouse&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/mouse.webp',
 'con chuột', 'mouse');
SET @v_mouse := LAST_INSERT_ID();

-- board game
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=board+game&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/board_game.webp',
 'trò chơi cờ bàn', 'board game');
SET @v_board_game := LAST_INSERT_ID();

-- helicopter
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=helicopter&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/helicopter.webp',
 'trực thăng', 'helicopter');
SET @v_helicopter := LAST_INSERT_ID();

-- teddy
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=teddy&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/teddy.webp',
 'gấu bông', 'teddy');
SET @v_teddy := LAST_INSERT_ID();

-- radio
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=radio&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/radio.webp',
 'đài radio', 'radio');
SET @v_radio := LAST_INSERT_ID();

-- box
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=box&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/box.webp',
 'cái hộp', 'box');
SET @v_box := LAST_INSERT_ID();

-- old
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=old&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/old.webp',
 'cũ', 'old');
SET @v_old := LAST_INSERT_ID();

-- new
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=new&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/new.webp',
 'mới', 'new');
SET @v_new := LAST_INSERT_ID();

-- ------------------------------------------------------------
-- 3. PART_VOCABULARIES (nối part Toys 2 với 12 vocab)
-- ------------------------------------------------------------
INSERT INTO `part_vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `part_id`, `vocabulary_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1,  @part_toys_2, @v_ship),
(NOW(), 1, 0, NOW(), 1, 2,  @part_toys_2, @v_computer),
(NOW(), 1, 0, NOW(), 1, 3,  @part_toys_2, @v_balloon),
(NOW(), 1, 0, NOW(), 1, 4,  @part_toys_2, @v_keyboard),
(NOW(), 1, 0, NOW(), 1, 5,  @part_toys_2, @v_mouse),
(NOW(), 1, 0, NOW(), 1, 6,  @part_toys_2, @v_board_game),
(NOW(), 1, 0, NOW(), 1, 7,  @part_toys_2, @v_helicopter),
(NOW(), 1, 0, NOW(), 1, 8,  @part_toys_2, @v_teddy),
(NOW(), 1, 0, NOW(), 1, 9,  @part_toys_2, @v_radio),
(NOW(), 1, 0, NOW(), 1, 10, @part_toys_2, @v_box),
(NOW(), 1, 0, NOW(), 1, 11, @part_toys_2, @v_old),
(NOW(), 1, 0, NOW(), 1, 12, @part_toys_2, @v_new);

-- ------------------------------------------------------------
-- 4. SESSIONS (4 vòng, payload NULL)
-- ------------------------------------------------------------

-- Vòng 1: FLASHCARD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Flashcard toys vocabulary', 'FLASHCARD', 1, NULL,
 'Flashcard: Toys', @part_toys_2);

-- Vòng 2: MATCH_WORD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Match word toys vocabulary', 'MATCH_WORD', 2, NULL,
 'Match Word: Toys', @part_toys_2);

-- Vòng 3: SPEAKING
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Speaking toys vocabulary', 'SPEAKING', 3, NULL,
 'Speaking: Toys', @part_toys_2);

-- Vòng 4: RE_ORDER
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Re-order toys vocabulary', 'RE_ORDER', 4, NULL,
 'Re-order: Toys', @part_toys_2);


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
  'title', 'Grammar: Want (Yes/No & Wh-Questions)',
  'blocks', JSON_ARRAY(
    JSON_OBJECT('order', 1,  'type', 'TEXT_SPEECH', 'text', 'Let''s learn to ask about wants (Yes/No question)!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let''s+learn+to+ask+about+wants+Yes+No+question!&type=2'),
    JSON_OBJECT('order', 2,  'type', 'EXPLANATION', 'text', 'We use "Does he/she want ... ?" to ask if a third person wants something. Not me. Not you.'),
    JSON_OBJECT('order', 3,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/grammar_part2_1.webp'),
    JSON_OBJECT('order', 4,  'type', 'EXPLANATION', 'text', 'In this picture, Jim wants to know if Ben wants a robot / a helicopter. He asks Kim. So Ben is the third person in the conversation.'),
    JSON_OBJECT('order', 5,  'type', 'TEXT_SPEECH', 'text', 'Quick check! Choose the correct answers to fill in the blanks:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Choose+the+correct+answers+to+fill+in+the+blanks:&type=2'),
    JSON_OBJECT('order', 6,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/grammar_part2_2.webp'),
    JSON_OBJECT('order', 7,  'type', 'QUESTION',    'text', '[] he want a robot? - Yes, he does.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+he+want+a+robot?+-+Yes,+he+does.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Does','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','Do','is_correct',FALSE))),
    JSON_OBJECT('order', 8,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/grammar_part2_3.webp'),
    JSON_OBJECT('order', 9,  'type', 'QUESTION',    'text', 'Does she [] a radio? - No, she doesn''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+she+want+a+radio?+-+No,+she+doesn%27t.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','want','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','wants','is_correct',FALSE))),
    JSON_OBJECT('order', 10, 'type', 'TEXT_SPEECH', 'text', 'Next, let''s learn how to ask about wants using "What" questions!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Next,+let''s+learn+how+to+ask+about+wants+using+What+questions!&type=2'),
    JSON_OBJECT('order', 11, 'type', 'EXPLANATION', 'text', 'We use "What does he/she want?" to ask about the thing a third person wants. Not me. Not you.'),
    JSON_OBJECT('order', 12, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/grammar_part2_4.webp'),
    JSON_OBJECT('order', 13, 'type', 'EXPLANATION', 'text', 'In this picture, Jim wants to know the toy Ben wants. He asks Kim. Ben is the third person in the conversation.'),
    JSON_OBJECT('order', 14, 'type', 'TEXT_SPEECH', 'text', 'Quick check! Choose the correct answers to fill in the blanks:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Choose+the+correct+answers+to+fill+in+the+blanks:&type=2'),
    JSON_OBJECT('order', 15, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/grammar_part2_5.webp'),
    JSON_OBJECT('order', 16, 'type', 'QUESTION',    'text', 'What [] he want? - He wants a helicopter.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+does+he+want?+-+He+wants+a+helicopter.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','does','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','can','is_correct',FALSE))),
    JSON_OBJECT('order', 17, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/grammar_part2_6.webp'),
    JSON_OBJECT('order', 18, 'type', 'QUESTION',    'text', 'What does she want? - She [] a teddy.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+does+she+want?+-+She+wants+a+teddy.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','wants','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','does','is_correct',FALSE)))
  )
),
 'Grammar: Want (Yes/No & Wh-Questions)', @part_toys_2);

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
  'title', 'Fill in Blank: Want',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', '[] he want a ship? - No, he doesn''t.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/fill_in_blank_part2_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+he+want+a+ship%3F+-+No%2C+he+doesn%27t.&type=2',
      'answer', 'Does',
      'distractors', JSON_ARRAY('Do')
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'Does he [] a computer? - No, he doesn''t.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/fill_in_blank_part2_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+he+want+a+computer%3F+-+No%2C+he+doesn%27t.&type=2',
      'answer', 'want',
      'distractors', JSON_ARRAY('would')
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Does he want a keyboard? - Yes, he [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/fill_in_blank_part2_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+he+want+a+keyboard%3F+-+Yes%2C+he+does.&type=2',
      'answer', 'does',
      'distractors', JSON_ARRAY('want')
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Does she want a balloon? - No, she [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/fill_in_blank_part2_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+she+want+a+balloon%3F+-+No%2C+she+doesn%27t.&type=2',
      'answer', 'doesn''t',
      'distractors', JSON_ARRAY('does')
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', '[] does he want? - He wants a mouse.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/fill_in_blank_part2_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+does+he+want%3F+-+He+wants+a+mouse.&type=2',
      'answer', 'What',
      'distractors', JSON_ARRAY('Who')
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'What does she []? - She wants a doll.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/fill_in_blank_part2_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+does+she+want%3F+-+She+wants+a+doll.&type=2',
      'answer', 'want',
      'distractors', JSON_ARRAY('do')
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', '[] Jim want a ship? - No, he doesn''t. He wants a new plane.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/fill_in_blank_part2_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+Jim+want+a+ship%3F+-+No%2C+he+doesn%27t.+He+wants+a+new+plane.&type=2',
      'answer', 'Does',
      'distractors', JSON_ARRAY('What')
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'Does Lucy [] a doll? - Yes, she does. She wants a nice doll.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/fill_in_blank_part2_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+Lucy+want+a+doll%3F+-+Yes%2C+she+does.+She+wants+a+nice+doll.&type=2',
      'answer', 'want',
      'distractors', JSON_ARRAY('what')
    )
  )
),
 'Fill in Blank: Want', @part_toys_2);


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
  'title', 'Re-order Sentence: want (Challenge 2)',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'He wants a computer.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/re_order_part2_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+wants+a+computer.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'What does Lucy want?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/re_order_part2_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+does+Lucy+want%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'He wants a mouse and a keyboard.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/re_order_part2_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+wants+a+mouse+and+a+keyboard.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Does she want a big house?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/re_order_part2_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+she+want+a+big+house%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Does Ben want a plane?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/re_order_part2_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+Ben+want+a+plane%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'She wants a beautiful teddy.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/re_order_part2_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+wants+a+beautiful+teddy.&type=2'
    )
  )
),
 'Re-order Sentence: want (Challenge 2)', @part_toys_2);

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
      'sentence', 'Does Kim want a balloon? No, she doesn''t.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/speaking_part2_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+Kim+want+a+balloon%3F+No%2C+she+doesn%27t.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'Does Kim want a teddy? Yes, she does.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/speaking_part2_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+Kim+want+a+teddy%3F+Yes%2C+she+does.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Does Ben want a robot? No, he doesn''t.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/speaking_part2_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+Ben+want+a+robot%3F+No%2C+he+doesn%27t.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Does Ben want a helicopter? Yes, he does.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/speaking_part2_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+Ben+want+a+helicopter%3F+Yes%2C+he+does.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'What does Kim want? She wants a teddy.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/speaking_part2_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+does+Kim+want%3F+She+wants+a+teddy.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'What does Ben want? He wants a new helicopter.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Toys/speaking_part2_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+does+Ben+want%3F+He+wants+a+new+helicopter.&type=2'
    )
  )
),
 'Speaking Sentence: Toys', @part_toys_2);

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
  'title', 'Conversation: Want',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'question', JSON_OBJECT('type', 'question', 'text', 'What does he want?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+does+he+want%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'He wants a mouse.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+wants+a+mouse.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, he doesn''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+he+doesn%27t.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 2,
      'question', JSON_OBJECT('type', 'question', 'text', 'Does he want a computer?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+he+want+a+computer%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, he does.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+he+does.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'It''s his computer.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+his+computer.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 3,
      'question', JSON_OBJECT('type', 'question', 'text', 'She wants a beautiful teddy.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+wants+a+beautiful+teddy.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'What does she want?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+does+she+want%3F&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Does she want a plane?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+she+want+a+plane%3F&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 4,
      'question', JSON_OBJECT('type', 'question', 'text', 'No, she doesn''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+she+doesn%27t.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Does Jenny want a board game?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+Jenny+want+a+board+game%3F&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'What does Jenny want?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+does+Jenny+want%3F&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 5,
      'question', JSON_OBJECT('type', 'question', 'text', 'What does Jim want?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+does+Jim+want%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'He wants a balloon.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+wants+a+balloon.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, he does.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+he+does.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 6,
      'question', JSON_OBJECT('type', 'question', 'text', 'Does Henry want a box?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+Henry+want+a+box%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, he does.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+he+does.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'It''s Henry''s box.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+Henry%27s+box.&type=2', 'is_correct', FALSE)
      )
    )
  )
),
 'Conversation: Want', @part_toys_2);