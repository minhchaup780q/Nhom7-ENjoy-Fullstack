-- ============================================================
-- SAMPLE DATA FOR enjoy_learning_db
-- Topic: Free Time Activities (tạo mới)
-- 1 part duy nhất: Free Time Activities
-- 13 vocab + session 1..5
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
-- 1. TOPIC: Free Time Activities (tạo mới)
-- ------------------------------------------------------------
INSERT INTO `topics`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `description`, `order_index`, `thumbnail_url`, `title`, `level_id`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'Free time activities', 16,
 'https://example.com/placeholder-free-time-activities-thumbnail.webp',
 'Free Time Activities', @level_pre_a1);

SET @topic_free_time := LAST_INSERT_ID();

SELECT @topic_free_time AS topic_free_time_id;

-- ------------------------------------------------------------
-- 2. PART: Free Time Activities
-- ------------------------------------------------------------
INSERT INTO `parts`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `title`, `topic_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1, 'Free Time Activities', @topic_free_time);

SET @part_free_time := LAST_INSERT_ID();

SELECT @part_free_time AS part_free_time_id;

-- ------------------------------------------------------------
-- 3. VOCABULARIES (13 từ)
-- ------------------------------------------------------------

-- bag
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=bag&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/bag.webp',
 'túi xách', 'bag');
SET @v_bag := LAST_INSERT_ID();

-- camera
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=camera&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/camera.webp',
 'máy ảnh', 'camera');
SET @v_camera := LAST_INSERT_ID();

-- enjoy
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=enjoy&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/enjoy.webp',
 'tận hưởng', 'enjoy');
SET @v_enjoy := LAST_INSERT_ID();

-- fish
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=fish&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/fish.webp',
 'câu cá', 'fish');
SET @v_fish := LAST_INSERT_ID();

-- fly a kite
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=fly+a+kite&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/fly_a_kite.webp',
 'thả diều', 'fly a kite');
SET @v_fly_a_kite := LAST_INSERT_ID();

-- hat
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=hat&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/hat.webp',
 'cái mũ', 'hat');
SET @v_hat := LAST_INSERT_ID();

-- have fun
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=have+fun&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/have_fun.webp',
 'vui vẻ', 'have fun');
SET @v_have_fun := LAST_INSERT_ID();

-- listen to music
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=listen+to+music&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/listen_to_music.webp',
 'nghe nhạc', 'listen to music');
SET @v_listen_to_music := LAST_INSERT_ID();

-- play football
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=play+football&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/play_football.webp',
 'chơi đá bóng', 'play football');
SET @v_play_football := LAST_INSERT_ID();

-- run
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=run&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/run.webp',
 'chạy', 'run');
SET @v_run := LAST_INSERT_ID();

-- sunglasses
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=sunglasses&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/sunglasses.webp',
 'kính mát', 'sunglasses');
SET @v_sunglasses := LAST_INSERT_ID();

-- swim
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=swim&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/swim.webp',
 'bơi lội', 'swim');
SET @v_swim := LAST_INSERT_ID();

-- take photos
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=take+photos&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/take_photos.webp',
 'chụp ảnh', 'take photos');
SET @v_take_photos := LAST_INSERT_ID();

-- ------------------------------------------------------------
-- 4. PART_VOCABULARIES (nối part Free Time Activities với 13 vocab)
-- ------------------------------------------------------------
INSERT INTO `part_vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `part_id`, `vocabulary_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1,  @part_free_time, @v_bag),
(NOW(), 1, 0, NOW(), 1, 2,  @part_free_time, @v_camera),
(NOW(), 1, 0, NOW(), 1, 3,  @part_free_time, @v_enjoy),
(NOW(), 1, 0, NOW(), 1, 4,  @part_free_time, @v_fish),
(NOW(), 1, 0, NOW(), 1, 5,  @part_free_time, @v_fly_a_kite),
(NOW(), 1, 0, NOW(), 1, 6,  @part_free_time, @v_hat),
(NOW(), 1, 0, NOW(), 1, 7,  @part_free_time, @v_have_fun),
(NOW(), 1, 0, NOW(), 1, 8,  @part_free_time, @v_listen_to_music),
(NOW(), 1, 0, NOW(), 1, 9,  @part_free_time, @v_play_football),
(NOW(), 1, 0, NOW(), 1, 10, @part_free_time, @v_run),
(NOW(), 1, 0, NOW(), 1, 11, @part_free_time, @v_sunglasses),
(NOW(), 1, 0, NOW(), 1, 12, @part_free_time, @v_swim),
(NOW(), 1, 0, NOW(), 1, 13, @part_free_time, @v_take_photos);

-- ------------------------------------------------------------
-- 5. SESSIONS (5 vòng)
-- ------------------------------------------------------------

-- Vòng 1: FLASHCARD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Flashcard free time activities vocabulary', 'FLASHCARD', 1, NULL,
 'Flashcard: Free Time Activities', @part_free_time);

-- Vòng 2: MATCH_WORD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Match word free time activities vocabulary', 'MATCH_WORD', 2, NULL,
 'Match Word: Free Time Activities', @part_free_time);

-- Vòng 3: SPEAKING
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Speaking free time activities vocabulary', 'SPEAKING', 3, NULL,
 'Speaking: Free Time Activities', @part_free_time);

-- Vòng 4: RE_ORDER
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Re-order free time activities vocabulary', 'RE_ORDER', 4, NULL,
 'Re-order: Free Time Activities', @part_free_time);

-- Vòng 5: DRAG_DROP
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Drag drop free time activities vocabulary', 'DRAG_DROP', 5,
 JSON_OBJECT(
  'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/drag_drop_Free_Time_Activities.webp',
  'audio_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/drag_drop_free_time_activities.mp3',
  'coordinates', JSON_ARRAY(
    JSON_OBJECT('word','play football','x',0.192, 'y',0.6046,'width',0.1087,'height',0.0756),
    JSON_OBJECT('word','run',          'x',0.0054,'y',0.1884,'width',0.1087,'height',0.0756),
    JSON_OBJECT('word','fly a kite',   'x',0.4105,'y',0.2551,'width',0.1087,'height',0.0756),
    JSON_OBJECT('word','swim',         'x',0.553, 'y',0.2573,'width',0.1087,'height',0.0756),
    JSON_OBJECT('word','fish',         'x',0.8392,'y',0.1128,'width',0.1087,'height',0.0756),
    JSON_OBJECT('word','take photos',  'x',0.758, 'y',0.5017,'width',0.1087,'height',0.0756),
    JSON_OBJECT('word','walk',         'x',0.6517,'y',0.784, 'width',0.1087,'height',0.0756)
  )
),
 'Drag Drop: Free Time Activities', @part_free_time);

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
  'title', 'Like/Enjoy + V-ing; Me too/So do I',
  'blocks', JSON_ARRAY(
    JSON_OBJECT('order', 1,  'type', 'TEXT_SPEECH', 'text', 'Let''s learn grammar!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Let''s+learn+grammar!&type=2'),
    JSON_OBJECT('order', 2,  'type', 'TEXT_SPEECH', 'text', 'We use the structure: Subject + like / enjoy + V-ing to talk about activities or hobbies we love.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=We+use+the+structure:+Subject+like+enjoy+V-ing+to+talk+about+activities+or+hobbies+we+love.&type=2'),
    JSON_OBJECT('order', 3,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/grammar_1.webp'),
    JSON_OBJECT('order', 4,  'type', 'EXPLANATION', 'text', 'How to make V-ing'),
    JSON_OBJECT('order', 5,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/grammar_2.webp'),
    JSON_OBJECT('order', 6,  'type', 'TEXT_SPEECH', 'text', 'Quick check! Look and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Look+and+choose+the+correct+answer:&type=2'),
    JSON_OBJECT('order', 7,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/grammar_3.webp'),
    JSON_OBJECT('order', 8,  'type', 'QUESTION',    'text', 'I like [].', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+walking.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','walking','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','walk','is_correct',FALSE))),
    JSON_OBJECT('order', 9,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/grammar_4.webp'),
    JSON_OBJECT('order', 10, 'type', 'QUESTION',    'text', 'They like [].', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+like+running.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','running','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','runing','is_correct',FALSE))),
    JSON_OBJECT('order', 11, 'type', 'TEXT_SPEECH', 'text', 'Next, how to use "Me too!" and "So do I!"', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Next,+how+to+use+Me+too!+and+So+do+I!&type=2'),
    JSON_OBJECT('order', 12, 'type', 'EXPLANATION', 'text', 'When someone says they like something, and you want to say "I like that too!", we can use:'),
    JSON_OBJECT('order', 13, 'type', 'EXPLANATION', 'text', '"Me too!" -> Great with friends!'),
    JSON_OBJECT('order', 14, 'type', 'EXPLANATION', 'text', '"So do I!" -> A bit more polite.'),
    JSON_OBJECT('order', 15, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/grammar_5.webp'),
    JSON_OBJECT('order', 16, 'type', 'TEXT_SPEECH', 'text', 'Quick check! Look and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Quick+check!+Look+and+choose+the+correct+answer:&type=2'),
    JSON_OBJECT('order', 17, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/grammar_6.webp'),
    JSON_OBJECT('order', 18, 'type', 'QUESTION',    'text', 'I like playing football. - [] too.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+playing+football.+-+Me+too.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Me','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','My','is_correct',FALSE))),
    JSON_OBJECT('order', 19, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/grammar_7.webp'),
    JSON_OBJECT('order', 20, 'type', 'QUESTION',    'text', 'I like this bag. - So [] I.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+this+bag.+-+So+do+I.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','do','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','am','is_correct',FALSE)))
  )
),
 'Like/Enjoy + V-ing; Me too/So do I', @part_free_time);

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
  'title', 'Fill in Blank: Like / Enjoy + V-ing',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'I like [] on the sand.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/fill_in_blank_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+walking+on+the+sand.&type=2',
      'answer', 'walking',
      'distractors', JSON_ARRAY('walk', 'walks')
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'I like playing football. - So [] I.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/fill_in_blank_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+playing+football.+-+So+do+I%21&type=2',
      'answer', 'do',
      'distractors', JSON_ARRAY('am', 'is')
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'I enjoy listening to music. - [] too.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/fill_in_blank_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+enjoy+listening+to+music.+-+Me+too%21&type=2',
      'answer', 'Me',
      'distractors', JSON_ARRAY('I', 'My')
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Max [] fishing.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/fill_in_blank_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Max+enjoys+fishing.&type=2',
      'answer', 'enjoys',
      'distractors', JSON_ARRAY('enjoy', 'enjoying')
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Mymy [] taking photos!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/fill_in_blank_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Mymy+likes+taking+photos%21&type=2',
      'answer', 'likes',
      'distractors', JSON_ARRAY('like', 'liking')
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'I [] flying my kite.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/fill_in_blank_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+enjoy+flying+my+kite.&type=2',
      'answer', 'enjoy',
      'distractors', JSON_ARRAY('enjoys', 'enjoying')
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'I enjoy walking. - [] too!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/fill_in_blank_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+enjoy+walking.+-+Me+too%21&type=2',
      'answer', 'Me',
      'distractors', JSON_ARRAY('I', 'My')
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'I like listening to music. - [] do I!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/fill_in_blank_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+listening+to+music.+-+So+do+I%21&type=2',
      'answer', 'So',
      'distractors', JSON_ARRAY('Yes', 'See')
    )
  )
),
 'Fill in Blank: Like / Enjoy + V-ing', @part_free_time);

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
  'title', 'Re-order Sentence: Free Time Activities',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'I like walking on the sand.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/re_order_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+walking+on+the+sand.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'I like playing football. - So do I!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/re_order_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+playing+football.+-+So+do+I%21&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'I enjoy listening to music. - Me too!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/re_order_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+enjoy+listening+to+music.+-+Me+too%21&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Max enjoys fishing.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/re_order_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Max+enjoys+fishing.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Mymy likes taking photos!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/re_order_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Mymy+likes+taking+photos%21&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'I enjoy flying my kite.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/re_order_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+enjoy+flying+my+kite.&type=2'
    )
  )
),
 'Re-order Sentence: Free Time Activities', @part_free_time);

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
  'title', 'Speaking Sentence: Free Time Activities',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'I like playing football.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/speaking_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+playing+football.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'She likes taking photos.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/speaking_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+likes+taking+photos.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'They enjoy flying kites.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/speaking_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+enjoy+flying+kites.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'They like swimming.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/speaking_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+like+swimming.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Me too!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/speaking_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Me+too%21&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'So do I!',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FreeTimeActivities/speaking_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=So+do+I%21&type=2'
    )
  )
),
 'Speaking Sentence: Free Time Activities', @part_free_time);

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
  'title', 'Conversation: Free Time Activities',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'question', JSON_OBJECT('type', 'question', 'text', 'What does he like doing at the beach?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+does+he+like+doing+at+the+beach%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'He likes flying a kite.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+likes+flying+a+kite.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'She likes flying a kite.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+likes+flying+a+kite.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 2,
      'question', JSON_OBJECT('type', 'question', 'text', 'What do you like doing at the beach?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+do+you+like+doing+at+the+beach%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'I like swimming.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+swimming.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Swimming is not good.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Swimming+is+not+good.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 3,
      'question', JSON_OBJECT('type', 'question', 'text', 'What do they enjoy doing at the beach?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+do+they+enjoy+doing+at+the+beach%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'They enjoy playing football.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+enjoy+playing+football.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'They are playing football.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+are+playing+football.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 4,
      'question', JSON_OBJECT('type', 'question', 'text', 'I like walking.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+walking.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'So do I.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=So+do+I.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'So am I.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=So+am+I.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 5,
      'question', JSON_OBJECT('type', 'question', 'text', 'I enjoy listening to music.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+enjoy+listening+to+music.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Me too.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Me+too.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'I too.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+too.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 6,
      'question', JSON_OBJECT('type', 'question', 'text', 'I enjoy having fun.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+enjoy+having+fun.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Me too.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Me+too.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Walking is good.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Walking+is+good.&type=2', 'is_correct', FALSE)
      )
    )
  )
),
 'Conversation: Free Time Activities', @part_free_time);