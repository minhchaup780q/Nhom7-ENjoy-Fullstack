-- ============================================================
-- SAMPLE DATA FOR enjoy_learning_db
-- Topic: Action (tạo mới)
-- 1 part duy nhất: Action
-- 9 vocab + session 1..4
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
-- 1. TOPIC: Action (tạo mới)
-- ------------------------------------------------------------
INSERT INTO `topics`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `description`, `order_index`, `thumbnail_url`, `title`, `level_id`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'Action verbs', 14,
 'https://example.com/placeholder-action-thumbnail.webp',
 'Action', @level_pre_a1);

SET @topic_action := LAST_INSERT_ID();

SELECT @topic_action AS topic_action_id;

-- ------------------------------------------------------------
-- 2. PART: Action
-- ------------------------------------------------------------
INSERT INTO `parts`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `title`, `topic_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1, 'Action', @topic_action);

SET @part_action := LAST_INSERT_ID();

SELECT @part_action AS part_action_id;

-- ------------------------------------------------------------
-- 3. VOCABULARIES (9 từ)
-- ------------------------------------------------------------

-- clean
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=clean&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/clean.webp',
 'dọn dẹp', 'clean');
SET @v_clean := LAST_INSERT_ID();

-- close
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=close&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/close.webp',
 'đóng', 'close');
SET @v_close := LAST_INSERT_ID();

-- give
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=give&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/give.webp',
 'đưa', 'give');
SET @v_give := LAST_INSERT_ID();

-- look at
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=look+at&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/look_at.webp',
 'nhìn', 'look at');
SET @v_look_at := LAST_INSERT_ID();

-- open
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=open&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/open.webp',
 'mở', 'open');
SET @v_open := LAST_INSERT_ID();

-- pick up
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=pick+up&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/pick_up.webp',
 'nhặt', 'pick up');
SET @v_pick_up := LAST_INSERT_ID();

-- point to
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=point+to&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/point_to.webp',
 'chỉ vào', 'point to');
SET @v_point_to := LAST_INSERT_ID();

-- put
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=put&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/put.webp',
 'đặt', 'put');
SET @v_put := LAST_INSERT_ID();

-- show
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=show&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/show.webp',
 'cho xem', 'show');
SET @v_show := LAST_INSERT_ID();

-- ------------------------------------------------------------
-- 4. PART_VOCABULARIES (nối part Action với 9 vocab)
-- ------------------------------------------------------------
INSERT INTO `part_vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `part_id`, `vocabulary_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1, @part_action, @v_clean),
(NOW(), 1, 0, NOW(), 1, 2, @part_action, @v_close),
(NOW(), 1, 0, NOW(), 1, 3, @part_action, @v_give),
(NOW(), 1, 0, NOW(), 1, 4, @part_action, @v_look_at),
(NOW(), 1, 0, NOW(), 1, 5, @part_action, @v_open),
(NOW(), 1, 0, NOW(), 1, 6, @part_action, @v_pick_up),
(NOW(), 1, 0, NOW(), 1, 7, @part_action, @v_point_to),
(NOW(), 1, 0, NOW(), 1, 8, @part_action, @v_put),
(NOW(), 1, 0, NOW(), 1, 9, @part_action, @v_show);

-- ------------------------------------------------------------
-- 5. SESSIONS (4 vòng, payload NULL)
-- ------------------------------------------------------------

-- Vòng 1: FLASHCARD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Flashcard action vocabulary', 'FLASHCARD', 1, NULL,
 'Flashcard: Action', @part_action);

-- Vòng 2: MATCH_WORD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Match word action vocabulary', 'MATCH_WORD', 2, NULL,
 'Match Word: Action', @part_action);

-- Vòng 3: SPEAKING
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Speaking action vocabulary', 'SPEAKING', 3, NULL,
 'Speaking: Action', @part_action);

-- Vòng 4: RE_ORDER
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Re-order action vocabulary', 'RE_ORDER', 4, NULL,
 'Re-order: Action', @part_action);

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
  'title', 'Grammar: Imperatives',
  'blocks', JSON_ARRAY(
    JSON_OBJECT('order', 1,  'type', 'TEXT_SPEECH', 'text', 'Let''s learn grammar!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let''s+learn+grammar!&type=2'),
    JSON_OBJECT('order', 2,  'type', 'TEXT_SPEECH', 'text', 'We use imperatives to tell someone what to do.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=We+use+imperatives+to+tell+someone+what+to+do.&type=2'),
    JSON_OBJECT('order', 3,  'type', 'EXPLANATION', 'text', 'The imperative is the same as the verb. We use the verb without "you".'),
    JSON_OBJECT('order', 4,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/grammar_1.webp'),
    JSON_OBJECT('order', 5,  'type', 'EXPLANATION', 'text', 'We can add "please" to make it more polite.'),
    JSON_OBJECT('order', 6,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/grammar_2.webp'),
    JSON_OBJECT('order', 7,  'type', 'TEXT_SPEECH', 'text', 'Quick check! Look and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Look+and+choose+the+correct+answer:&type=2'),
    JSON_OBJECT('order', 8,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/grammar_3.webp'),
    JSON_OBJECT('order', 9,  'type', 'QUESTION',    'text', '[] your bag.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Pick+up+your+bag.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Pick up','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','Point to','is_correct',FALSE))),
    JSON_OBJECT('order', 10, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/grammar_4.webp'),
    JSON_OBJECT('order', 11, 'type', 'QUESTION',    'text', '[] the window.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Open+the+window.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Open','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','You open','is_correct',FALSE))),
    JSON_OBJECT('order', 12, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/grammar_5.webp'),
    JSON_OBJECT('order', 13, 'type', 'QUESTION',    'text', 'Give me the dress, [].', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Give+me+the+dress,+please.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','please','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','yes','is_correct',FALSE)))
  )
),
 'Grammar: Imperatives', @part_action);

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
  'title', 'Fill in Blank: Imperatives',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', '[] your hat.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/fill_in_blank_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Pick+up+your+hat.&type=2',
      'answer', 'Pick up',
      'distractors', JSON_ARRAY('Point to')
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', '[] the boots.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/fill_in_blank_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Give+me+the+boots.&type=2',
      'answer', 'Give me',
      'distractors', JSON_ARRAY('Look at')
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', '[] the box.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/fill_in_blank_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Close+the+box.&type=2',
      'answer', 'Close',
      'distractors', JSON_ARRAY('Open')
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', '[] the T-shirt on the floor!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/fill_in_blank_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Pick+up+the+T-shirt+on+the+floor%21&type=2',
      'answer', 'Pick up',
      'distractors', JSON_ARRAY('Point to')
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', '[] the cap on the chair.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/fill_in_blank_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Put+the+cap+on+the+chair.&type=2',
      'answer', 'Put',
      'distractors', JSON_ARRAY('Pick up')
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', '[] me the red socks.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/fill_in_blank_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Show+me+the+red+socks.&type=2',
      'answer', 'Show',
      'distractors', JSON_ARRAY('Give')
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', '[] me the dress.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/fill_in_blank_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Give+me+the+dress.&type=2',
      'answer', 'Give',
      'distractors', JSON_ARRAY('Show')
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', '[] the bag.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/fill_in_blank_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Open+the+bag.&type=2',
      'answer', 'Open',
      'distractors', JSON_ARRAY('Show me')
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', '[] the black boots.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/fill_in_blank_9.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Clean+the+black+boots.&type=2',
      'answer', 'Clean',
      'distractors', JSON_ARRAY('Point to', 'Put')
    ),
    JSON_OBJECT(
      'order', 10,
      'sentence', '[] the red cap.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/fill_in_blank_10.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Point+to+the+red+cap.&type=2',
      'answer', 'Point to',
      'distractors', JSON_ARRAY('Open', 'Pick up')
    )
  )
),
 'Fill in Blank: Imperatives', @part_action);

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
  'title', 'Re-order Sentence: Imperatives (Challenge 2)',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'Give me the jacket.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/re_order_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Give+me+the+jacket.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'Please clean the boots.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/re_order_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Please+clean+the+boots.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Look at the blue shirt.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/re_order_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Look+at+the+blue+shirt.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Point to the red cap.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/re_order_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Point+to+the+red+cap.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Please open the box.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/re_order_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Please+open+the+box.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Close the door, please.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/re_order_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Close+the+door%2C+please.&type=2'
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'Put the hat on the table.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/re_order_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Put+the+hat+on+the+table.&type=2'
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'Pick up the jeans.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/re_order_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Pick+up+the+jeans.&type=2'
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', 'Show me the trousers, please.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/re_order_9.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Show+me+the+trousers%2C+please.&type=2'
    )
  )
),
 'Re-order Sentence: Imperatives (Challenge 2)', @part_action);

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
  'title', 'Speaking Sentence: Actions',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'Pick up your jeans.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/speaking_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Pick+up+your+jeans.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'Clean your shoes.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/speaking_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Clean+your+shoes.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Open the box.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/speaking_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Open+the+box.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Look at the bag.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/speaking_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Look+at+the+bag.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Give me the jacket.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/speaking_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Give+me+the+jacket.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Close the door.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/speaking_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Close+the+door.&type=2'
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'Put on your hat.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/speaking_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Put+on+your+hat.&type=2'
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'Show me the shirt.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Action/speaking_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Show+me+the+shirt.&type=2'
    )
  )
),
 'Speaking Sentence: Actions', @part_action);

-- ============================================================
-- SESSION 10: CONVERSATION  (order_index = 10)
--   Item 5: giữ nguyên cấu trúc đảo (answer = câu mệnh lệnh cần chọn)
-- ============================================================
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 NULL, 'CONVERSATION', 10,
 JSON_OBJECT(
  'title', 'Conversation: Imperatives',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'question', JSON_OBJECT('type', 'question', 'text', 'Please show me the blue shirt.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Please+show+me+the+blue+shirt.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Here you are.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Here+you+are.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Close the shirt.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Close+the+shirt.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 2,
      'question', JSON_OBJECT('type', 'question', 'text', 'Okay Mom!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Okay+Mom%21&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Put the skirt on the bed.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Put+the+skirt+on+the+bed.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'You open the skirt.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=You+open+the+skirt.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 3,
      'question', JSON_OBJECT('type', 'question', 'text', 'Look at the pink dress.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Look+at+the+pink+dress.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'It''s beautiful!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+beautiful%21&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, I do.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+I+do.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 4,
      'question', JSON_OBJECT('type', 'question', 'text', 'Pick up the jeans, please.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Pick+up+the+jeans%2C+please.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Okay!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Okay%21&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, it isn''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+it+isn%27t.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 5,
      'question', JSON_OBJECT('type', 'question', 'text', 'Here you are.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Here+you+are.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Give me the shorts, please.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Give+me+the+shorts%2C+please.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Please look at the shorts.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Please+look+at+the+shorts.&type=2', 'is_correct', FALSE)
      )
    )
  )
),
 'Conversation: Imperatives', @part_action);