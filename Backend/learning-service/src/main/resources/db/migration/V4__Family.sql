-- ============================================================
-- SAMPLE DATA FOR enjoy_learning_db
-- Topic: Family (tạo mới)
-- 1 part duy nhất: Family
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

-- Kiểm tra: phải ra số, không NULL
SELECT @level_pre_a1 AS level_pre_a1_id;

-- ------------------------------------------------------------
-- 1. TOPIC: Family (tạo mới)
-- ------------------------------------------------------------
INSERT INTO `topics`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `description`, `order_index`, `thumbnail_url`, `title`, `level_id`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'Family members', 4,
 'https://example.com/placeholder-family-thumbnail.webp',
 'Family', @level_pre_a1);

SET @topic_family := LAST_INSERT_ID();

-- Kiểm tra
SELECT @topic_family AS topic_family_id;

-- ------------------------------------------------------------
-- 2. PART: Family (part duy nhất)
-- ------------------------------------------------------------
INSERT INTO `parts`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `title`, `topic_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1, 'Family', @topic_family);

SET @part_family := LAST_INSERT_ID();

-- Kiểm tra
SELECT @part_family AS part_family_id;

-- ------------------------------------------------------------
-- 3. VOCABULARIES (11 từ)
-- ------------------------------------------------------------

-- family
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=family&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/family.webp',
 'gia đình', 'family');
SET @v_family := LAST_INSERT_ID();

-- mother
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=mother&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/mother.webp',
 'mẹ', 'mother');
SET @v_mother := LAST_INSERT_ID();

-- mum
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=mum&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/mum.webp',
 'mẹ', 'mum');
SET @v_mum := LAST_INSERT_ID();

-- father
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=father&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/father.webp',
 'bố / cha', 'father');
SET @v_father := LAST_INSERT_ID();

-- dad
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=dad&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/dad.webp',
 'bố', 'dad');
SET @v_dad := LAST_INSERT_ID();

-- grandfather
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=grandfather&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grandfather.webp',
 'ông', 'grandfather');
SET @v_grandfather := LAST_INSERT_ID();

-- grandpa
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=grandpa&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grandpa.webp',
 'ông', 'grandpa');
SET @v_grandpa := LAST_INSERT_ID();

-- grandmother
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=grandmother&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grandmother.webp',
 'bà', 'grandmother');
SET @v_grandmother := LAST_INSERT_ID();

-- grandma
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=grandma&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grandma.webp',
 'bà', 'grandma');
SET @v_grandma := LAST_INSERT_ID();

-- sister
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=sister&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/sister.webp',
 'chị/em gái', 'sister');
SET @v_sister := LAST_INSERT_ID();

-- brother
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=brother&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/brother.webp',
 'anh/em trai', 'brother');
SET @v_brother := LAST_INSERT_ID();

-- ------------------------------------------------------------
-- 4. PART_VOCABULARIES (nối part Family với 11 vocab)
-- ------------------------------------------------------------
INSERT INTO `part_vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `part_id`, `vocabulary_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1,  @part_family, @v_family),
(NOW(), 1, 0, NOW(), 1, 2,  @part_family, @v_mother),
(NOW(), 1, 0, NOW(), 1, 3,  @part_family, @v_mum),
(NOW(), 1, 0, NOW(), 1, 4,  @part_family, @v_father),
(NOW(), 1, 0, NOW(), 1, 5,  @part_family, @v_dad),
(NOW(), 1, 0, NOW(), 1, 6,  @part_family, @v_grandfather),
(NOW(), 1, 0, NOW(), 1, 7,  @part_family, @v_grandpa),
(NOW(), 1, 0, NOW(), 1, 8,  @part_family, @v_grandmother),
(NOW(), 1, 0, NOW(), 1, 9,  @part_family, @v_grandma),
(NOW(), 1, 0, NOW(), 1, 10, @part_family, @v_sister),
(NOW(), 1, 0, NOW(), 1, 11, @part_family, @v_brother);

-- ------------------------------------------------------------
-- 5. SESSIONS (5 vòng)
-- ------------------------------------------------------------

-- Vòng 1: FLASHCARD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Flashcard family vocabulary', 'FLASHCARD', 1, NULL,
 'Flashcard: Family', @part_family);

-- Vòng 2: MATCH_WORD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Match word family vocabulary', 'MATCH_WORD', 2, NULL,
 'Match Word: Family', @part_family);

-- Vòng 3: SPEAKING
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Speaking family vocabulary', 'SPEAKING', 3, NULL,
 'Speaking: Family', @part_family);

-- Vòng 4: RE_ORDER
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Re-order family vocabulary', 'RE_ORDER', 4, NULL,
 'Re-order: Family', @part_family);

-- Vòng 5: DRAG_DROP
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Drag drop family vocabulary', 'DRAG_DROP', 5,
 JSON_OBJECT(
  'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/drag_drop_family.webp',
  'audio_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/drag_drop_family.mp3',
  'coordinates', JSON_ARRAY(
    JSON_OBJECT('word','Lucy', 'x',0.138,  'y',0.4545,'width',0.1138,'height',0.06),
    JSON_OBJECT('word','Pat',  'x',0.788,  'y',0.4282,'width',0.1138,'height',0.06),
    JSON_OBJECT('word','Liz',  'x',0.4167, 'y',0.627, 'width',0.1138,'height',0.06),
    JSON_OBJECT('word','Eric', 'x',0.273,  'y',0.6251,'width',0.1138,'height',0.06),
    JSON_OBJECT('word','Hugo', 'x',0.053,  'y',0.7751,'width',0.1138,'height',0.06)
  )
),
 'Drag Drop: Family', @part_family);


-- ⚠️ Đổi tên biến này cho đúng part Family của bạn
-- SET @part_family := LAST_INSERT_ID(); -- (bạn đã chạy ở script tạo part)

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
  'title', 'Grammar: Family & Friends',
  'blocks', JSON_ARRAY(
    JSON_OBJECT('order', 1,  'type', 'TEXT_SPEECH', 'text', 'We use "Who is..." to ask about a person.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=We+use+Who+is+to+ask+about+a+person.&type=2'),
    JSON_OBJECT('order', 2,  'type', 'TEXT_SPEECH', 'text', 'You could use ''she'' for ONE girl/woman and ''he'' for ONE boy/man.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=You+could+use+she+for+ONE+girl+woman+and+he+for+ONE+boy+man.&type=2'),
    JSON_OBJECT('order', 3,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grammar_1.webp'),
    JSON_OBJECT('order', 4,  'type', 'EXPLANATION', 'text', 'This person is Andy''s sister. So he says "She''s my sister."'),
    JSON_OBJECT('order', 5,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grammar_2.webp'),
    JSON_OBJECT('order', 6,  'type', 'EXPLANATION', 'text', 'This person is NOT Andy''s sister. So he says "She isn''t my sister."'),
    JSON_OBJECT('order', 7,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grammar_3.webp'),
    JSON_OBJECT('order', 8,  'type', 'EXPLANATION', 'text', 'For TWO OR MORE people, use "they" and "are".'),
    JSON_OBJECT('order', 9,  'type', 'TEXT_SPEECH', 'text', 'Now listen and choose the correct word.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Now+listen+and+choose+the+correct+word.&type=2'),
    JSON_OBJECT('order', 10, 'type', 'QUESTION',    'text', 'Is she your sister? - Yes, she [].', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+she+your+sister?+-+Yes,+she+is.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','is','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','isn''t','is_correct',FALSE))),
    JSON_OBJECT('order', 11, 'type', 'TEXT_SPEECH', 'text', 'Now move to Grammar 2.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Now+move+to+Grammar+2.&type=2'),
    JSON_OBJECT('order', 12, 'type', 'TEXT_SPEECH', 'text', 'We use "Is he/she ...?" to check who a person is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=We+use+Is+he+she+to+check+who+a+person+is.&type=2'),
    JSON_OBJECT('order', 13, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grammar_4.webp'),
    JSON_OBJECT('order', 14, 'type', 'EXPLANATION', 'text', 'Andy''s friends don''t know if the girl is his sister. They ask: "Is she your sister?" She is, so Andy says: "Yes, she is."'),
    JSON_OBJECT('order', 15, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grammar_5.webp'),
    JSON_OBJECT('order', 16, 'type', 'EXPLANATION', 'text', 'This person is NOT Andy''s sister. So he says "No, she isn''t."'),
    JSON_OBJECT('order', 17, 'type', 'EXPLANATION', 'text', 'For MORE THAN TWO people, use "they" and "are".'),
    JSON_OBJECT('order', 18, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grammar_6.webp'),
    JSON_OBJECT('order', 19, 'type', 'TEXT_SPEECH', 'text', 'Now choose the correct option.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Now+choose+the+correct+option.&type=2'),
    JSON_OBJECT('order', 20, 'type', 'QUESTION',    'text', 'she/your sister/Is/?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+she+your+sister?&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Is she your sister?','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','Your sister is she?','is_correct',FALSE))),
    JSON_OBJECT('order', 21, 'type', 'QUESTION',    'text', '[] they your mom and dad?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Are+they+your+mom+and+dad?&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Are','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','Is','is_correct',FALSE)))
  )
),
 'Grammar: Family & Friends', @part_family);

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
  'title', 'Fill in Blank: Family & Friends',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'This is my []. He is Jim.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grammar_fill_in_blank_grandfather.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=This+is+my+grandfather.+He+is+Jim.&type=2',
      'answer', 'grandfather',
      'distractors', JSON_ARRAY('grandmother', 'mother', 'father')
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'Who is this? This is my []. He is Joe.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grammar_fill_in_blank_dad.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Who+is+this%3F+This+is+my+dad.+He+is+Joe.&type=2',
      'answer', 'dad',
      'distractors', JSON_ARRAY('mom', 'grandma', 'grandpa')
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Who is he? He is my []. He''s a boy.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grammar_fill_in_blank_brother.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Who+is+he%3F+He+is+my+brother.+He%27s+a+boy.&type=2',
      'answer', 'brother',
      'distractors', JSON_ARRAY('boy', 'girl', 'sister')
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Is she your mum? No, she isn''t. This is my [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grammar_fill_in_blank_sister.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+she+your+mum%3F+No%2C+she+isn%27t.+This+is+my+sister.&type=2',
      'answer', 'sister',
      'distractors', JSON_ARRAY('boy', 'girl', 'brother')
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', '[] is my mother. She''s Anna.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grammar_fill_in_blank_she.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+is+my+mother.+She%27s+Anna.&type=2',
      'answer', 'She',
      'distractors', JSON_ARRAY('They', 'He', 'I')
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Is she Grace? Yes, she is. She is my [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grammar_fill_in_blank_grandmother.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+she+Grace%3F+Yes%2C+she+is.+She+is+my+grandmother.&type=2',
      'answer', 'grandmother',
      'distractors', JSON_ARRAY('father', 'mother', 'grandfather')
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', '[] is she? She''s my sister.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grammar_fill_in_blank_who.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Who+is+she%3F+She%27s+my+sister.&type=2',
      'answer', 'Who',
      'distractors', JSON_ARRAY('She', 'What', 'Whom')
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'Who is []? This is my brother.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grammar_fill_in_blank_this.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Who+is+this%3F+This+is+my+brother.&type=2',
      'answer', 'this',
      'distractors', JSON_ARRAY('them', 'those', 'that')
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', 'Who is []? He''s Andy.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grammar_fill_in_blank_he.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Who+is+he%3F+He%27s+Andy.&type=2',
      'answer', 'he',
      'distractors', JSON_ARRAY('her', 'his', 'she')
    ),
    JSON_OBJECT(
      'order', 10,
      'sentence', 'Who are []? They are my friends.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grammar_fill_in_blank_they.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Who+are+they%3F+They+are+my+friends.&type=2',
      'answer', 'they',
      'distractors', JSON_ARRAY('them', 'she', 'he')
    ),
    JSON_OBJECT(
      'order', 11,
      'sentence', 'She''s Cassie. She''s a [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grammar_fill_in_blank_girl.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She%27s+Cassie.+She%27s+a+girl.&type=2',
      'answer', 'girl',
      'distractors', JSON_ARRAY('buy', 'guy', 'boy')
    ),
    JSON_OBJECT(
      'order', 12,
      'sentence', 'He''s Bin. [] a boy.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Family/grammar_fill_in_blank_hes.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=He%27s+Bin.+He%27s+a+boy.&type=2',
      'answer', 'He''s',
      'distractors', JSON_ARRAY('They''re', 'She''s')
    )
  )
),
 'Fill in Blank: Family & Friends', @part_family);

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
  'title', 'Re-order Sentence: Family & Friends',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'This is Hugo. He is my brother.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Number/grammar_fill_in_blank_nine.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=This+is+Hugo.+He+is+my+brother.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'This is Sue. She is my sister',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Number/grammar_fill_in_blank_nine.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=This+is+Sue.+She+is+my+sister&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'This is Bin. He''s a boy.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Number/grammar_fill_in_blank_nine.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=This+is+Bin.+He%27s+a+boy.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'They are Randy, Mymy and Cassie. They are 1 boy and 2 girls.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Number/grammar_fill_in_blank_nine.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+are+Randy%2C+Mymy+and+Cassie.+They+are+1+boy+and+2+girls.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'No, she isn''t. She''s my grandma.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Number/grammar_fill_in_blank_nine.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+she+isn%27t.+She%27s+my+grandma.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'She''s Summer. She''s a girl.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Number/grammar_fill_in_blank_nine.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She%27s+Summer.+She%27s+a+girl.&type=2'
    )
  )
),
 'Re-order Sentence: Family & Friends', @part_family);

-- ============================================================
-- SESSION 9: SPEAKING_SENTENCE  (order_index = 9)
--   (Giữ nguyên dấu ’ (curly) như bạn cung cấp — nếu muốn
--    đồng bộ straight quote '' thì báo mình đổi.)
-- ============================================================
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 NULL, 'SPEAKING_SENTENCE', 9,
 JSON_OBJECT(
  'title', 'Speaking Sentence: Family & Friends',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'This is Sue. She’s my sister.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Number/grammar_fill_in_blank_nine.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=This+is+Sue.+She%27s+my+sister.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'This is Tom. He''s my brother.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Number/grammar_fill_in_blank_nine.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=This+is+Tom.+He%27s+my+brother.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'This is my mom. She is Anna.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Number/grammar_fill_in_blank_nine.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=This+is+my+mom.+She+is+Anna.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'He’s my dad. He’s Joe.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Number/grammar_fill_in_blank_nine.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=He%27s+my+dad.+He%27s+Joe.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'This is my grandmother. She is Grace.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Number/grammar_fill_in_blank_nine.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=This+is+my+grandmother.+She+is+Grace.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'This is my grandfather. He is Dan.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Number/grammar_fill_in_blank_nine.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=This+is+my+grandfather.+He+is+Dan.&type=2'
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'They are my mom and dad. They aren’t his mom and dad.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Number/grammar_fill_in_blank_nine.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+are+my+mom+and+dad.+They+aren%27t+his+mom+and+dad.&type=2'
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'They are his grandma and grandpa.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/Number/grammar_fill_in_blank_nine.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+are+his+grandma+and+grandpa.&type=2'
    )
  )
),
 'Speaking Sentence: Family & Friends', @part_family);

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
  'title', 'Conversation: Family & Friends',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'question', JSON_OBJECT('type', 'question', 'text', 'Who is this?', 'audio_url', 'https://statics.flyer.vn/audio/e5e02049fa7943f98d7ae51f55178c51'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'This is my grandmother.', 'audio_url', 'https://statics.flyer.vn/audio/650ce7b500e043ce80becc9f67f74fd5', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'My grandmother is in the classroom.', 'audio_url', 'https://statics.flyer.vn/audio/4028a6cd17cf497488ebf82b99af2717', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 2,
      'question', JSON_OBJECT('type', 'question', 'text', 'Is she your mom?', 'audio_url', 'https://statics.flyer.vn/audio/4b7345fe8da24c9a8b3e5e910f1ad96f'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'No, she isn''t.', 'audio_url', 'https://statics.flyer.vn/audio/a8196a6d6f6442af80df44e43adea09f', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, she is.', 'audio_url', 'https://statics.flyer.vn/audio/3f6e3e90e5314bc69036b4a47075755b', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 3,
      'question', JSON_OBJECT('type', 'question', 'text', 'Who are they?', 'audio_url', 'https://statics.flyer.vn/audio/d0e7dabb1fac48538ab18bd96fa1f52b'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'They are my friends.', 'audio_url', 'https://statics.flyer.vn/audio/439e5377b06c41b4af2a8d320a5cbd61', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'He is my friend.', 'audio_url', 'https://statics.flyer.vn/audio/7e8c4c3b706a4ac0a290e82299452ad8', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 4,
      'question', JSON_OBJECT('type', 'question', 'text', 'Are they your friends?', 'audio_url', 'https://statics.flyer.vn/audio/0ed8123192d7407eb7be31da4498fc41'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, they are my friends.', 'audio_url', 'https://statics.flyer.vn/audio/463eeb77f91a4e52b878947e8cd29878', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, they are under the chair.', 'audio_url', 'https://statics.flyer.vn/audio/77ff863826fa4fcab6afd0cd11deccb4', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 5,
      'question', JSON_OBJECT('type', 'question', 'text', 'Who''s this?', 'audio_url', 'https://statics.flyer.vn/audio/00f65ab4a22446cf8e23405b4366faf1'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'This is my sister.', 'audio_url', 'https://statics.flyer.vn/audio/535de33ce0b1450d90e3bf6d4577c423', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'He is my sister.', 'audio_url', 'https://statics.flyer.vn/audio/48668780a9b543c39ed798d5e95a4ae2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 6,
      'question', JSON_OBJECT('type', 'question', 'text', 'Is this your brother?', 'audio_url', 'https://statics.flyer.vn/audio/a55ee1b8d2ff407bac16269f011cfe28'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, this is my brother.', 'audio_url', 'https://statics.flyer.vn/audio/ff8199e79b004e00ab3205cfca3f9c26', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, this isn''t my brother.', 'audio_url', 'https://statics.flyer.vn/audio/94cf43fb73314f04b5de10d35572006a', 'is_correct', FALSE)
      )
    )
  )
),
 'Conversation: Family & Friends', @part_family);