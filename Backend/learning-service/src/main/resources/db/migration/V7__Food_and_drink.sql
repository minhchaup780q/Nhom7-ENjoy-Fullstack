-- ============================================================
-- SAMPLE DATA FOR enjoy_learning_db
-- Topic: Food and drink (tạo mới)
-- 1 part duy nhất: Food and drink
-- 10 vocab + session 1..5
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
-- 1. TOPIC: Food and drink (tạo mới)
-- ------------------------------------------------------------
INSERT INTO `topics`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `description`, `order_index`, `thumbnail_url`, `title`, `level_id`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'Food and drink', 7,
 'https://example.com/placeholder-food-and-drink-thumbnail.webp',
 'Food and drink', @level_pre_a1);

SET @topic_food_drink := LAST_INSERT_ID();

SELECT @topic_food_drink AS topic_food_drink_id;

-- ------------------------------------------------------------
-- 2. PART: Food and drink (part duy nhất)
-- ------------------------------------------------------------
INSERT INTO `parts`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `title`, `topic_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1, 'Food and drink', @topic_food_drink);

SET @part_food_drink := LAST_INSERT_ID();

SELECT @part_food_drink AS part_food_drink_id;

-- ------------------------------------------------------------
-- 3. VOCABULARIES (10 từ)
-- ------------------------------------------------------------

-- burger
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=burger&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/burger.webp',
 'bánh burger', 'burger');
SET @v_burger := LAST_INSERT_ID();

-- chicken
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=chicken&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/chicken.webp',
 'thịt gà', 'chicken');
SET @v_chicken := LAST_INSERT_ID();

-- cake
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=cake&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/cake.webp',
 'bánh ngọt', 'cake');
SET @v_cake := LAST_INSERT_ID();

-- chocolate
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=chocolate&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/chocolate.webp',
 'sô-cô-la', 'chocolate');
SET @v_chocolate := LAST_INSERT_ID();

-- bread
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=bread&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/bread.webp',
 'bánh mì', 'bread');
SET @v_bread := LAST_INSERT_ID();

-- lemonade
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=lemonade&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/lemonade.webp',
 'nước chanh', 'lemonade');
SET @v_lemonade := LAST_INSERT_ID();

-- water
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=water&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/water.webp',
 'nước', 'water');
SET @v_water := LAST_INSERT_ID();

-- banana
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=banana&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/banana.webp',
 'quả chuối', 'banana');
SET @v_banana := LAST_INSERT_ID();

-- salad
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=salad&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/salad.webp',
 'rau trộn', 'salad');
SET @v_salad := LAST_INSERT_ID();

-- mango
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=mango&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/mango.webp',
 'quả xoài', 'mango');
SET @v_mango := LAST_INSERT_ID();

-- ------------------------------------------------------------
-- 4. PART_VOCABULARIES (nối part Food and drink với 10 vocab)
-- ------------------------------------------------------------
INSERT INTO `part_vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `part_id`, `vocabulary_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1,  @part_food_drink, @v_burger),
(NOW(), 1, 0, NOW(), 1, 2,  @part_food_drink, @v_chicken),
(NOW(), 1, 0, NOW(), 1, 3,  @part_food_drink, @v_cake),
(NOW(), 1, 0, NOW(), 1, 4,  @part_food_drink, @v_chocolate),
(NOW(), 1, 0, NOW(), 1, 5,  @part_food_drink, @v_bread),
(NOW(), 1, 0, NOW(), 1, 6,  @part_food_drink, @v_lemonade),
(NOW(), 1, 0, NOW(), 1, 7,  @part_food_drink, @v_water),
(NOW(), 1, 0, NOW(), 1, 8,  @part_food_drink, @v_banana),
(NOW(), 1, 0, NOW(), 1, 9,  @part_food_drink, @v_salad),
(NOW(), 1, 0, NOW(), 1, 10, @part_food_drink, @v_mango);

-- ------------------------------------------------------------
-- 5. SESSIONS (5 vòng)
-- ------------------------------------------------------------

-- Vòng 1: FLASHCARD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Flashcard food and drink vocabulary', 'FLASHCARD', 1, NULL,
 'Flashcard: Food and drink', @part_food_drink);

-- Vòng 2: MATCH_WORD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Match word food and drink vocabulary', 'MATCH_WORD', 2, NULL,
 'Match Word: Food and drink', @part_food_drink);

-- Vòng 3: SPEAKING
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Speaking food and drink vocabulary', 'SPEAKING', 3, NULL,
 'Speaking: Food and drink', @part_food_drink);

-- Vòng 4: RE_ORDER
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Re-order food and drink vocabulary', 'RE_ORDER', 4, NULL,
 'Re-order: Food and drink', @part_food_drink);

-- Vòng 5: DRAG_DROP
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Drag drop food and drink vocabulary', 'DRAG_DROP', 5,
 JSON_OBJECT(
  'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/drag_drop_foodanddrink.webp',
  'audio_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/drag_drop_food_and_drink_full.mp3',
  'coordinates', JSON_ARRAY(
    JSON_OBJECT('word','2', 'x',0.5917,'y',0.4777,'width',0.1313,'height',0.0863),
    JSON_OBJECT('word','3', 'x',0.318, 'y',0.3877,'width',0.1313,'height',0.0863),
    JSON_OBJECT('word','5', 'x',0.4467,'y',0.669, 'width',0.1313,'height',0.0863),
    JSON_OBJECT('word','4', 'x',0.683, 'y',0.7346,'width',0.1313,'height',0.0863),
    JSON_OBJECT('word','7', 'x',0.503, 'y',0.2302,'width',0.1313,'height',0.0863),
    JSON_OBJECT('word','8', 'x',0.683, 'y',0.3202,'width',0.1313,'height',0.0863),
    JSON_OBJECT('word','9', 'x',0.8355,'y',0.384, 'width',0.1313,'height',0.0863),
    JSON_OBJECT('word','6', 'x',0.8417,'y',0.6071,'width',0.1313,'height',0.0863),
    JSON_OBJECT('word','10','x',0.2293,'y',0.6821,'width',0.1313,'height',0.0863)
  )
),
 'Drag Drop: Food and drink', @part_food_drink);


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
  'title', 'Grammar: Like / Likes & Do/Does',
  'blocks', JSON_ARRAY(
    JSON_OBJECT('order', 1,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grammar_part1_1.webp'),
    JSON_OBJECT('order', 2,  'type', 'EXPLANATION', 'text', 'Little Duck is happy when he has water -> He says: "I like water".'),
    JSON_OBJECT('order', 3,  'type', 'TEXT_SPEECH', 'text', 'With "I, you, we, they", we use the base verb "like".', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=With+I,+you,+we,+they,+we+use+the+base+verb+like.&type=2'),
    JSON_OBJECT('order', 4,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grammar_part1_2.webp'),
    JSON_OBJECT('order', 5,  'type', 'EXPLANATION', 'text', 'Little Duck isn''t happy when he has lemonade -> He says: "I don''t like lemonade".'),
    JSON_OBJECT('order', 6,  'type', 'TEXT_SPEECH', 'text', 'With "I, you, we, they", we use "do not (don''t) + like".', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=With+I,+you,+we,+they,+we+use+do+not+don%27t+++like.&type=2'),
    JSON_OBJECT('order', 7,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grammar_part1_3.webp'),
    JSON_OBJECT('order', 8,  'type', 'EXPLANATION', 'text', 'When we want to ask Little Duck if he likes water, we say: "Do you like water?" -> He likes water, so he says: "Yes, I do".'),
    JSON_OBJECT('order', 9,  'type', 'EXPLANATION', 'text', 'When we want to ask Little Duck if he likes lemonade, we say: "Do you like lemonade?" -> He doesn''t like lemonade, so he says: "No, I don''t".'),
    JSON_OBJECT('order', 10, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grammar_part1_4.webp'),
    JSON_OBJECT('order', 11, 'type', 'EXPLANATION', 'text', 'Grandma Duck is happy when she has bread -> Little Duck says: "She likes bread".'),
    JSON_OBJECT('order', 12, 'type', 'TEXT_SPEECH', 'text', 'With "he, she, it", we add "s" to the verb. ("likes")', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=With+he,+she,+it,+we+add+s+to+the+verb.+likes&type=2'),
    JSON_OBJECT('order', 13, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grammar_part1_5.webp'),
    JSON_OBJECT('order', 14, 'type', 'EXPLANATION', 'text', 'Grandma Duck isn''t happy when she has burgers -> Little Duck says: "She doesn''t like burgers".'),
    JSON_OBJECT('order', 15, 'type', 'TEXT_SPEECH', 'text', 'With "he, she, it", we use "does not (doesn''t) + like".', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=With+he,+she,+it,+we+use+does+not+doesn%27t+++like.&type=2'),
    JSON_OBJECT('order', 16, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grammar_part1_6.webp'),
    JSON_OBJECT('order', 17, 'type', 'EXPLANATION', 'text', 'When Little Duck wants to ask others if Grandma Duck likes bread, he says: "Does she like bread?" -> She likes bread, so we say: "Yes, she does."'),
    JSON_OBJECT('order', 18, 'type', 'EXPLANATION', 'text', 'When Little Duck wants to ask others if Grandma Duck likes burgers, he says: "Does she like burgers?" -> She doesn''t like burgers, so we say: "No, she doesn''t".'),
    JSON_OBJECT('order', 19, 'type', 'TEXT_SPEECH', 'text', 'Now choose the correct answers.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Now+choose+the+correct+answers.&type=2'),
    JSON_OBJECT('order', 20, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grammar_part1_7.webp'),
    JSON_OBJECT('order', 21, 'type', 'QUESTION',    'text', 'I [] burgers.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+burgers.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','like','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','likes','is_correct',FALSE))),
    JSON_OBJECT('order', 22, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grammar_part1_8.webp'),
    JSON_OBJECT('order', 23, 'type', 'QUESTION',    'text', 'She [] chocolate.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+likes+chocolate.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','likes','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','like','is_correct',FALSE))),
    JSON_OBJECT('order', 24, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grammar_part1_9.webp'),
    JSON_OBJECT('order', 25, 'type', 'QUESTION',    'text', 'Does Grandma Duck like mangoes? - Yes, she [].', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+Grandma+Duck+like+mangoes?+-+Yes,+she+does.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','does','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','do','is_correct',FALSE)))
  )
),
 'Grammar: Like / Likes & Do/Does', @part_food_drink);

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
  'title', 'Fill in Blank: Like / Likes',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'Bin [] chocolate.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_part1_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Bin+likes+chocolate.&type=2',
      'answer', 'likes',
      'distractors', JSON_ARRAY('like', 'doesn''t like')
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'I [] water.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_part1_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+water.&type=2',
      'answer', 'like',
      'distractors', JSON_ARRAY('don''t like', 'likes')
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Grandma Duck [] like salad.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_part1_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Grandma+Duck+doesn%27t+like+salad.&type=2',
      'answer', 'doesn''t',
      'distractors', JSON_ARRAY('does', 'don''t')
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'I [] bananas.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_part1_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+don%27t+like+bananas.&type=2',
      'answer', 'don''t like',
      'distractors', JSON_ARRAY('likes', 'doesn''t like')
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Does Andy like burgers? - Yes, he [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_part1_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+Andy+like+burgers%3F+-+Yes%2C+he+does.&type=2',
      'answer', 'does',
      'distractors', JSON_ARRAY('do', 'doesn''t')
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Do you like lemonade? - No, I [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_part1_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Do+you+like+lemonade%3F+-+No%2C+I+don%27t.&type=2',
      'answer', 'don''t',
      'distractors', JSON_ARRAY('do', 'doesn''t')
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'Does Grandma Duck like mangoes? - [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_part1_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+Grandma+Duck+like+mangoes%3F+-+Yes%2C+she+does.&type=2',
      'answer', 'Yes, she does',
      'distractors', JSON_ARRAY('No, she does.', 'Yes, she doesn''t.')
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'What do you like? - I [] water.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_part1_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+do+you+like%3F+-+I+like+water.&type=2',
      'answer', 'like',
      'distractors', JSON_ARRAY('don''t like', 'likes')
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', '[] Grandma Duck like lemonade? - Yes, she does.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_part1_9.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+Grandma+Duck+like+lemonade%3F+-+Yes%2C+she+does.&type=2',
      'answer', 'Does',
      'distractors', JSON_ARRAY('Do', 'Has')
    ),
    JSON_OBJECT(
      'order', 10,
      'sentence', 'We''ve got [] at the party. - Great! Grandma Duck likes it.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_part1_10.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=We%27ve+got+bread+at+the+party.+-+Great%21+Grandma+Duck+likes+it.&type=2',
      'answer', 'bread',
      'distractors', JSON_ARRAY('burgers', 'chicken')
    ),
    JSON_OBJECT(
      'order', 11,
      'sentence', 'Does he like chocolate? - Yes, he [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_part1_11.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+he+like+chocolate%3F+-+Yes%2C+he+does.&type=2',
      'answer', 'does',
      'distractors', JSON_ARRAY('don''t', 'do')
    ),
    JSON_OBJECT(
      'order', 12,
      'sentence', 'What does Andy like? - He [] burgers.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_part1_12.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+does+Andy+like%3F+-+He+likes+burgers.&type=2',
      'answer', 'likes',
      'distractors', JSON_ARRAY('like', 'don''t like')
    ),
    JSON_OBJECT(
      'order', 13,
      'sentence', 'Does Grandma Duck like salad? - No, she [].',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_part1_13.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+Grandma+Duck+like+salad%3F+-+No%2C+she+doesn%27t.&type=2',
      'answer', 'doesn''t',
      'distractors', JSON_ARRAY('does', 'don''t')
    )
  )
),
'Fill in Blank: Like / Likes', @part_food_drink);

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
  'title', 'Re-order Sentence: like / don''t like (Challenge 1)',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'Bin likes chocolate.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/re_order_part1_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Bin+likes+chocolate.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'I like water.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/re_order_part1_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+water.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Grandma Duck doesn''t like salad.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/re_order_part1_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Grandma+Duck+doesn%27t+like+salad.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'I don''t like bananas.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/re_order_part1_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+don%27t+like+bananas.&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Does Andy like burgers? - Yes, he does.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/re_order_part1_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+Andy+like+burgers%3F+-+Yes%2C+he+does.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Do you like lemonade? - No, I don''t.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/re_order_part1_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Do+you+like+lemonade%3F+-+No%2C+I+don%27t.&type=2'
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'Does Grandma Duck like mangoes? - Yes, she does.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/re_order_part1_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+Grandma+Duck+like+mangoes%3F+-+Yes%2C+she+does.&type=2'
    )
  )
),
 'Re-order Sentence: like / don''t like (Challenge 1)', @part_food_drink);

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
  'title', 'Speaking Sentence: Food & Drink',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'He likes bread.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/speaking_part1_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=He+likes+bread.&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'They like chocolate.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/speaking_part1_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+like+chocolate.&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'She doesn''t like mangoes.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/speaking_part1_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+doesn%27t+like+mangoes.&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Does he like burgers?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/speaking_part1_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+he+like+burgers%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'I don''t like chicken.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/speaking_part1_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+don%27t+like+chicken.&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'They don''t like salad.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/speaking_part1_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=They+don%27t+like+salad.&type=2'
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'She doesn''t like lemonade.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/speaking_part1_7.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+doesn%27t+like+lemonade.&type=2'
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', 'My brother likes water.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/speaking_part1_8.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=My+brother+likes+water.&type=2'
    )
  )
),
 'Speaking Sentence: Food & Drink', @part_food_drink);

-- ============================================================
-- SESSION 10: CONVERSATION  (order_index = 10)
--   Mỗi item chỉ có 1 distractor (array 1 phần tử)
-- ============================================================
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 NULL, 'CONVERSATION', 10,
 JSON_OBJECT(
  'title', 'Conversation: Like / Likes',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'question', JSON_OBJECT('type', 'question', 'text', 'What do you like?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+do+you+like%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'I like bread and bananas.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+like+bread+and+bananas.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'I doesn''t like chocolate.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+doesn%27t+like+chocolate.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 2,
      'question', JSON_OBJECT('type', 'question', 'text', 'Does Mum like burgers?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+Mum+like+burgers%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'No, she doesn''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+she+doesn%27t.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, she is.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+she+is.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 3,
      'question', JSON_OBJECT('type', 'question', 'text', 'Do you like chicken?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Do+you+like+chicken%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, I do.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+I+do.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'No, I do.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+I+do.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 4,
      'question', JSON_OBJECT('type', 'question', 'text', 'Is it your bread?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Is+it+your+bread%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'No, I don''t like bread.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+I+don%27t+like+bread.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, it does.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+it+does.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 5,
      'question', JSON_OBJECT('type', 'question', 'text', 'Does Grandma like water or lemonade?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+Grandma+like+water+or+lemonade%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'She likes water. She doesn''t like lemonade.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=She+likes+water.+She+doesn%27t+like+lemonade.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, she doesn''t.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+she+doesn%27t.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 6,
      'question', JSON_OBJECT('type', 'question', 'text', 'Has Dad got mangoes?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Has+Dad+got+mangoes%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, he likes mangoes.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+he+likes+mangoes.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, he doesn''t like mangoes.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+he+doesn%27t+like+mangoes.&type=2', 'is_correct', FALSE)
      )
    )
  )
),
 'Conversation: Like / Likes', @part_food_drink);