-- ============================================================
-- SAMPLE DATA FOR enjoy_learning_db
-- Topic: Describing things (đã tồn tại)
-- PART 2: Describing things 2 (order_index = 2)
-- 13 vocab + session 1..5
--   FLASHCARD, MATCH_WORD, SPEAKING, RE_ORDER, DRAG_DROP
-- Chạy chung session với file part 1 (topic + part 1 đã có)
-- Áp dụng AUTO_INCREMENT + LAST_INSERT_ID(), không gán ID cố định
-- ============================================================

USE `enjoy_learning_db`;

-- ------------------------------------------------------------
-- 0. LẤY LẠI topic_id CỦA DESCRIBING THINGS (topic đã tồn tại)
-- ------------------------------------------------------------
SET @topic_describing := (
  SELECT id FROM topics WHERE title = 'Describing things' LIMIT 1
);

SELECT @topic_describing AS topic_describing_id;

-- ------------------------------------------------------------
-- 1. TẠO PART 2: Describing things 2
-- ------------------------------------------------------------
INSERT INTO `parts`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `title`, `topic_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 2, 'Describing things 2', @topic_describing);

SET @part_describing_2 := LAST_INSERT_ID();

SELECT @part_describing_2 AS part_describing_2_id;

-- ------------------------------------------------------------
-- 2. VOCABULARIES (13 từ — tạo mới hoàn toàn)
-- ------------------------------------------------------------

-- funny
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=funny&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/funny.webp',
 'buồn cười', 'funny');
SET @v_funny := LAST_INSERT_ID();

-- angry
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=angry&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/angry.webp',
 'tức giận', 'angry');
SET @v_angry := LAST_INSERT_ID();

-- beautiful
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=beautiful&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/beautiful.webp',
 'đẹp', 'beautiful');
SET @v_beautiful := LAST_INSERT_ID();

-- ugly
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=ugly&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/ugly.webp',
 'xấu', 'ugly');
SET @v_ugly := LAST_INSERT_ID();

-- happy
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=happy&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/happy.webp',
 'hạnh phúc', 'happy');
SET @v_happy := LAST_INSERT_ID();

-- sad
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=sad&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/sad.webp',
 'buồn', 'sad');
SET @v_sad := LAST_INSERT_ID();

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

-- ------------------------------------------------------------
-- 3. PART_VOCABULARIES (nối part Describing things 2 với 13 vocab)
-- ------------------------------------------------------------
INSERT INTO `part_vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `part_id`, `vocabulary_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1,  @part_describing_2, @v_funny),
(NOW(), 1, 0, NOW(), 1, 2,  @part_describing_2, @v_angry),
(NOW(), 1, 0, NOW(), 1, 3,  @part_describing_2, @v_beautiful),
(NOW(), 1, 0, NOW(), 1, 4,  @part_describing_2, @v_ugly),
(NOW(), 1, 0, NOW(), 1, 5,  @part_describing_2, @v_happy),
(NOW(), 1, 0, NOW(), 1, 6,  @part_describing_2, @v_sad),
(NOW(), 1, 0, NOW(), 1, 7,  @part_describing_2, @v_nice),
(NOW(), 1, 0, NOW(), 1, 8,  @part_describing_2, @v_big),
(NOW(), 1, 0, NOW(), 1, 9,  @part_describing_2, @v_small),
(NOW(), 1, 0, NOW(), 1, 10, @part_describing_2, @v_old),
(NOW(), 1, 0, NOW(), 1, 11, @part_describing_2, @v_young),
(NOW(), 1, 0, NOW(), 1, 12, @part_describing_2, @v_long),
(NOW(), 1, 0, NOW(), 1, 13, @part_describing_2, @v_short);

-- ------------------------------------------------------------
-- 4. SESSIONS (5 vòng)
-- ------------------------------------------------------------

-- Vòng 1: FLASHCARD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Flashcard describing things vocabulary', 'FLASHCARD', 1, NULL,
 'Flashcard: Describing things 2', @part_describing_2);

-- Vòng 2: MATCH_WORD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Match word describing things vocabulary', 'MATCH_WORD', 2, NULL,
 'Match Word: Describing things 2', @part_describing_2);

-- Vòng 3: SPEAKING
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Speaking describing things vocabulary', 'SPEAKING', 3, NULL,
 'Speaking: Describing things 2', @part_describing_2);

-- Vòng 4: RE_ORDER
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Re-order describing things vocabulary', 'RE_ORDER', 4, NULL,
 'Re-order: Describing things 2', @part_describing_2);

-- Vòng 5: DRAG_DROP
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Drag drop describing things vocabulary', 'DRAG_DROP', 5,
 JSON_OBJECT(
  'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/drag_drop_describingthings_part2.webp',
  'audio_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/drag_drop_descibing_things2.mp3',
  'coordinates', JSON_ARRAY(
    JSON_OBJECT('word','ugly',      'x',0.0255,'y',0.2396,'width',0.115,'height',0.0619),
    JSON_OBJECT('word','small',     'x',0.7342,'y',0.1589,'width',0.115,'height',0.0619),
    JSON_OBJECT('word','beautiful', 'x',0.603, 'y',0.7196,'width',0.115,'height',0.0619),
    JSON_OBJECT('word','sad',       'x',0.8642,'y',0.4889,'width',0.115,'height',0.0619),
    JSON_OBJECT('word','grey',      'x',0.0505,'y',0.7421,'width',0.115,'height',0.0619),
    JSON_OBJECT('word','angry',     'x',0.2018,'y',0.4271,'width',0.115,'height',0.0619)
  )
),  
 'Drag Drop: Describing things 2', @part_describing_2);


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
  'title', 'Has / hasn''t got & Has ... got? Questions',
  'blocks', JSON_ARRAY(
    JSON_OBJECT('order', 1,  'type', 'TEXT_SPEECH', 'text', 'We use ''has got'' to talk about things someone owns such as body parts (foot, hand, etc)', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=We+use+has+got+to+talk+about+things+someone+owns+such+as+body+parts+foot,+hand,+etc&type=2'),
    JSON_OBJECT('order', 2,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/grammar_part2_1.webp'),
    JSON_OBJECT('order', 3,  'type', 'EXPLANATION', 'text', 'In this picture, the donkey''s ears are long, so we say: "It''s got long ears." In the negative form, we say: "It hasn''t got short ears"'),
    JSON_OBJECT('order', 4,  'type', 'EXPLANATION', 'text', 'When someone asks if an animal has long ears, we can either answer "Yes, it has" if the animal has got long ears or "No, it hasn''t" when the animal hasn''t got long ears.'),
    JSON_OBJECT('order', 5,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/grammar_part2_2.webp'),
    JSON_OBJECT('order', 6,  'type', 'EXPLANATION', 'text', 'In this picture, the goat is small. It has got angry eyes, so we can say "He''s a small goat with angry eyes."'),
    JSON_OBJECT('order', 7,  'type', 'TEXT_SPEECH', 'text', 'Look at the picture, listen and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Look+at+the+picture,+listen+and+choose+the+correct+answer:&type=2'),
    JSON_OBJECT('order', 8,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/grammar_part2_3.webp'),
    JSON_OBJECT('order', 9,  'type', 'QUESTION',    'text', 'My cat [] small feet. It''s got big feet.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=My+cat+hasn''t+got+small+feet.+It''s+got+big+feet.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','hasn''t got','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','has got','is_correct',FALSE), JSON_OBJECT('id','opt_3','text','have got','is_correct',FALSE))),
    JSON_OBJECT('order', 10, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/grammar_part2_4.webp'),
    JSON_OBJECT('order', 11, 'type', 'QUESTION',    'text', '[] the cow got a blue face? - No, it hasn''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Has+the+cow+got+a+blue+face?+-+No,+it+hasn''t.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Has','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','Have','is_correct',FALSE), JSON_OBJECT('id','opt_3','text','Is','is_correct',FALSE))),
    JSON_OBJECT('order', 12, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/grammar_part2_5.webp'),
    JSON_OBJECT('order', 13, 'type', 'QUESTION',    'text', 'It''s an ugly spider with a [] head.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=It''s+an+ugly+spider+with+a+big+head.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','big','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','small','is_correct',FALSE), JSON_OBJECT('id','opt_3','text','ugly','is_correct',FALSE)))
  )
),
 'Has / hasn''t got & Has ... got? Questions', @part_describing_2);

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
  'title', 'Fill in Blank: Has Got',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'The cow has got a [] face.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part2_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=The+cow+has+got+a+sad+face.&type=2',
      'answer', 'sad',
      'distractors', JSON_ARRAY('happy', 'funny')
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'The horse [] white hair.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part2_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=The+horse+has+got+white+hair.&type=2',
      'answer', 'has got',
      'distractors', JSON_ARRAY('have got', 'hasn''t got')
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Has the donkey [] short ears? - No, it hasn''t.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part2_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Has+the+donkey+got+short+ears%3F+-+No%2C+it+hasn%27t.&type=2',
      'answer', 'got',
      'distractors', JSON_ARRAY('get', 'have')
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'The small goat has got [] eyes.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part2_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=The+small+goat+has+got+angry+eyes.&type=2',
      'answer', 'angry',
      'distractors', JSON_ARRAY('small', 'ugly')
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'The spider [] a big head.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part2_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=The+spider+%27s+got+a+big+head.&type=2',
      'answer', '''s got',
      'distractors', JSON_ARRAY('have', 'had')
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'The cat has got [] feet.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part2_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=The+cat+has+got+big+feet.&type=2',
      'answer', 'big',
      'distractors', JSON_ARRAY('ugly', 'blue')
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'It''s [] long hair.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part2_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+got+long+hair.&type=2',
      'answer', 'got',
      'distractors', JSON_ARRAY('get', 'has')
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'It''s got a [] face.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part2_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=It%27s+got+a+funny+face.&type=2',
      'answer', 'funny',
      'distractors', JSON_ARRAY('sad', 'nice')
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', 'It [] a big body.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part2_9.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=It+hasn%27t+got+a+big+body.&type=2',
      'answer', 'hasn''t got',
      'distractors', JSON_ARRAY('haven''t got', 'don''t got')
    ),
    JSON_OBJECT(
      'order', 10,
      'sentence', '[] the cat got a long face? - No, it hasn''t.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part2_10.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Has+the+cat+got+a+long+face%3F+-+No%2C+it+hasn%27t.&type=2',
      'answer', 'Has',
      'distractors', JSON_ARRAY('Have', 'Had')
    ),
    JSON_OBJECT(
      'order', 11,
      'sentence', 'Has the donkey [] small feet?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part2_11.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Has+the+donkey+got+small+feet%3F&type=2',
      'answer', 'got',
      'distractors', JSON_ARRAY('get', 'has')
    ),
    JSON_OBJECT(
      'order', 12,
      'sentence', 'The horse [] short legs.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/fill_in_blank_part2_12.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=The+horse+hasn%27t+got+short+legs.&type=2',
      'answer', 'hasn''t got',
      'distractors', JSON_ARRAY('haven''t got', 'has got')
    )
  )
),
 'Fill in Blank: Has Got', @part_describing_2);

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
  'title', 'Re-order Sentence: has/hasn''t got (Challenge 1)',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'The cow has got a sad face.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/re_order_part2_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=The+cow+has+got+a+sad+face.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'The horse has got white hair.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/re_order_part2_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=The+horse+has+got+white+hair.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Has the donkey got short ears?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/re_order_part2_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Has+the+donkey+got+short+ears%3F+-+No%2C+it+hasn%27t.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'The small goat has got angry eyes.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/re_order_part2_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=The+small+goat+has+got+angry+eyes.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'The spider''s got a big head.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/re_order_part2_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=The+spider%27s+got+a+big+head.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'The cat has got big feet.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/re_order_part2_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=The+cat+has+got+big+feet.&type=2'
    )
  )
),
 'Re-order Sentence: has/hasn''t got (Challenge 1)', @part_describing_2);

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
      'sentence', 'It has got a black tail.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/speaking_part2_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=It+has+got+a+black+tail.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'Has she got a happy dog?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/speaking_part2_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Has+she+got+a+happy+dog%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Have you got a funny sheep?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/speaking_part2_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+you+got+a+funny+sheep%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'He has got a beautiful goat.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/speaking_part2_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+has+got+a+beautiful+goat.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'She''s got a grey cat and he''s got a brown dog.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/speaking_part2_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She%27s+got+a+grey+cat+and+he%27s+got+a+brown+dog.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'John hasn''t got cows on the farm.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/DescribingThings/speaking_part2_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=John+hasn%27t+got+cows+on+the+farm.&type=2'
    )
  )
),
 'Speaking Sentence: Describing Things', @part_describing_2);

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
  'title', 'Conversation: Has Got',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'question', JSON_OBJECT('type', 'question', 'text', 'Have you got a young goat?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+you+got+a+young+goat%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, I have.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+I+have.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, I hasn''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+I+hasn%27t.&type=2', 'is_correct', FALSE),
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, I has.',   'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+I+has.&type=2',   'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 2,
      'question', JSON_OBJECT('type', 'question', 'text', 'Has it got a long tail?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Has+it+got+a+long+tail%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, it has.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+it+has.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, they haven''t.',            'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+they+haven%27t.&type=2', 'is_correct', FALSE),
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, she''s got a long pencil.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+she%27s+got+a+long+pencil.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 3,
      'question', JSON_OBJECT('type', 'question', 'text', 'Has she got a beautiful chicken?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Has+she+got+a+beautiful+chicken%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'No, she hasn''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+she+hasn%27t.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, it''s my chicken.',    'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+it%27s+my+chicken.&type=2', 'is_correct', FALSE),
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, I''ve got a chicken.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+I%27ve+got+a+chicken.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 4,
      'question', JSON_OBJECT('type', 'question', 'text', 'Has he got a small spider?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Has+he+got+a+small+spider%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, he has. It''s on the fence.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+he+has.+It%27s+on+the+fence.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, he hasn''t. He''s got a small cat.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+he+hasn%27t.+He%27s+got+a+small+cat.&type=2', 'is_correct', FALSE),
        JSON_OBJECT('type', 'distractor', 'text', 'There''s a spider on the pencil case.',   'audio_url', 'https://dict.youdao.com/dictvoice?audio=There%27s+a+spider+on+the+pencil+case.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 5,
      'question', JSON_OBJECT('type', 'question', 'text', 'Yes, they have. They''ve got two angry dogs!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+they+have.+They%27ve+got+two+angry+dogs%21&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Have they got a dog?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+they+got+a+dog%3F&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Have they got a cow?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+they+got+a+cow%3F&type=2', 'is_correct', FALSE),
        JSON_OBJECT('type', 'distractor', 'text', 'Have they got a cat?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+they+got+a+cat%3F&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 6,
      'question', JSON_OBJECT('type', 'question', 'text', 'No, I haven''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+I+haven%27t.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Have you got a big spider?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+you+got+a+big+spider%3F&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Has he got a big spider?',  'audio_url', 'https://dict.youdao.com/dictvoice?audio=Has+he+got+a+big+spider%3F&type=2', 'is_correct', FALSE),
        JSON_OBJECT('type', 'distractor', 'text', 'Has she got a big spider?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Has+she+got+a+big+spider%3F&type=2', 'is_correct', FALSE)
      )
    )
  )
),
 'Conversation: Has Got', @part_describing_2);