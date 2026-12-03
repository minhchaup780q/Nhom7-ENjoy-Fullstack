-- ============================================================
-- SAMPLE DATA FOR enjoy_learning_db
-- Topic: Food and drink (đã tồn tại)
-- PART 2: Food and drink 2 (order_index = 2)
-- 9 vocab + session 1..4
--   FLASHCARD, MATCH_WORD, SPEAKING, RE_ORDER (không có DRAG_DROP)
-- Chạy chung session với file part 1 (topic + part 1 đã có)
-- Áp dụng AUTO_INCREMENT + LAST_INSERT_ID(), không gán ID cố định
-- ============================================================

USE `enjoy_learning_db`;

-- ------------------------------------------------------------
-- 0. LẤY LẠI topic_id CỦA FOOD AND DRINK (topic đã tồn tại)
-- ------------------------------------------------------------
SET @topic_food_drink := (
  SELECT id FROM topics WHERE title = 'Food and drink' LIMIT 1
);

SELECT @topic_food_drink AS topic_food_drink_id;

-- ------------------------------------------------------------
-- 1. TẠO PART 2: Food and drink 2
-- ------------------------------------------------------------
INSERT INTO `parts`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `title`, `topic_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 2, 'Food and drink 2', @topic_food_drink);

SET @part_food_drink_2 := LAST_INSERT_ID();

SELECT @part_food_drink_2 AS part_food_drink_2_id;

-- ------------------------------------------------------------
-- 2. VOCABULARIES (9 từ — tạo mới hoàn toàn)
-- ------------------------------------------------------------

-- fruit
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=fruit&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fruit.webp',
 'trái cây', 'fruit');
SET @v_fruit := LAST_INSERT_ID();

-- apple
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=apple&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/apple.webp',
 'quả táo', 'apple');
SET @v_apple := LAST_INSERT_ID();

-- grapes
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=grapes&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grapes.webp',
 'quả nho', 'grapes');
SET @v_grapes := LAST_INSERT_ID();

-- orange
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=orange&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/orange.webp',
 'quả cam', 'orange');
SET @v_orange := LAST_INSERT_ID();

-- juice
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=juice&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/juice.webp',
 'nước ép', 'juice');
SET @v_juice := LAST_INSERT_ID();

-- meatballs
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=meatballs&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/meatballs.webp',
 'thịt viên', 'meatballs');
SET @v_meatballs := LAST_INSERT_ID();

-- beans
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=beans&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/beans.webp',
 'hạt đậu', 'beans');
SET @v_beans := LAST_INSERT_ID();

-- sausage
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=sausage&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/sausage.webp',
 'xúc xích', 'sausage');
SET @v_sausage := LAST_INSERT_ID();

-- meat
INSERT INTO `vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `audio_url`, `image_url`, `translation`, `word`)
VALUES
(NOW(), 1, 0, NOW(), 1,
 'https://dict.youdao.com/dictvoice?audio=meat&type=2',
 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/meat.webp',
 'thịt', 'meat');
SET @v_meat := LAST_INSERT_ID();

-- ------------------------------------------------------------
-- 3. PART_VOCABULARIES (nối part Food and drink 2 với 9 vocab)
-- ------------------------------------------------------------
INSERT INTO `part_vocabularies`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `order_index`, `part_id`, `vocabulary_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, 1, @part_food_drink_2, @v_fruit),
(NOW(), 1, 0, NOW(), 1, 2, @part_food_drink_2, @v_apple),
(NOW(), 1, 0, NOW(), 1, 3, @part_food_drink_2, @v_grapes),
(NOW(), 1, 0, NOW(), 1, 4, @part_food_drink_2, @v_orange),
(NOW(), 1, 0, NOW(), 1, 5, @part_food_drink_2, @v_juice),
(NOW(), 1, 0, NOW(), 1, 6, @part_food_drink_2, @v_meatballs),
(NOW(), 1, 0, NOW(), 1, 7, @part_food_drink_2, @v_beans),
(NOW(), 1, 0, NOW(), 1, 8, @part_food_drink_2, @v_sausage),
(NOW(), 1, 0, NOW(), 1, 9, @part_food_drink_2, @v_meat);

-- ------------------------------------------------------------
-- 4. SESSIONS (4 vòng, payload NULL)
-- ------------------------------------------------------------

-- Vòng 1: FLASHCARD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Flashcard food and drink vocabulary', 'FLASHCARD', 1, NULL,
 'Flashcard: Food and drink', @part_food_drink_2);

-- Vòng 2: MATCH_WORD
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Match word food and drink vocabulary', 'MATCH_WORD', 2, NULL,
 'Match Word: Food and drink', @part_food_drink_2);

-- Vòng 3: SPEAKING
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Speaking food and drink vocabulary', 'SPEAKING', 3, NULL,
 'Speaking: Food and drink', @part_food_drink_2);

-- Vòng 4: RE_ORDER
INSERT INTO `sessions`
(`create_at`, `create_by`, `is_delete`, `update_at`, `update_by`,
 `badge_id`, `description`, `session_type`, `order_index`, `payload`, `title`, `part_id`)
VALUES
(NOW(), 1, 0, NOW(), 1, NULL,
 'Re-order food and drink vocabulary', 'RE_ORDER', 4, NULL,
 'Re-order: Food and drink', @part_food_drink_2);



USE `enjoy_learning_db`;

-- @part_food_drink_2 đã được set ở script tạo part trước đó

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
  'title', 'Grammar: Would Like & Can I Have',
  'blocks', JSON_ARRAY(
    JSON_OBJECT('order', 1,  'type', 'TEXT_SPEECH', 'text', 'We use the structure: "Can I have ..., please?" when we want food or drink.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=We+use+the+structure+Can+I+have+please+when+we+want+food+or+drink.&type=2'),
    JSON_OBJECT('order', 2,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grammar_part2_1.webp'),
    JSON_OBJECT('order', 3,  'type', 'EXPLANATION', 'text', 'In this picture, the girl wants some fruit.'),
    JSON_OBJECT('order', 4,  'type', 'EXPLANATION', 'text', '→ So she says: "Can I have some fruit, please?"\nThe boy has got fruit, so he says: "Here you are."'),
    JSON_OBJECT('order', 5,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grammar_part2_2.webp'),
    JSON_OBJECT('order', 6,  'type', 'EXPLANATION', 'text', 'In this picture, the girl wants some meat.'),
    JSON_OBJECT('order', 7,  'type', 'EXPLANATION', 'text', '→ So she says: "Can I have some meat, please?"\nThe boy hasn''t got meat, so he says: "I''m sorry. I haven''t got any meat."'),
    JSON_OBJECT('order', 8,  'type', 'TEXT_SPEECH', 'text', 'Look at the picture, listen and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Look+at+the+picture,+listen+and+choose+the+correct+answer&type=2'),
    JSON_OBJECT('order', 9,  'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grammar_part2_3.webp'),
    JSON_OBJECT('order', 10, 'type', 'QUESTION',    'text', 'Can I have some beans, []?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+have+some+beans,+please%3F&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','thank you','is_correct',FALSE), JSON_OBJECT('id','opt_2','text','please','is_correct',TRUE))),
    JSON_OBJECT('order', 11, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grammar_part2_4.webp'),
    JSON_OBJECT('order', 12, 'type', 'QUESTION',    'text', 'Can I have some chocolate, please? - [].', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+have+some+chocolate,+please%3F+-+Here+you+are.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Yes, I''m sorry.','is_correct',FALSE), JSON_OBJECT('id','opt_2','text','Here you are.','is_correct',TRUE))),
    JSON_OBJECT('order', 13, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grammar_part2_5.webp'),
    JSON_OBJECT('order', 14, 'type', 'QUESTION',    'text', '[] some oranges, please? - I''m sorry. I haven''t got any oranges.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+have+some+oranges,+please%3F+-+I%27m+sorry.+I+haven%27t+got+any+oranges.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Can I have','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','Do you like','is_correct',FALSE))),
    JSON_OBJECT('order', 15, 'type', 'TEXT_SPEECH', 'text', 'Now, let''s talk about giving food!', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Now,+let%27s+talk+about+giving+food%21&type=2'),
    JSON_OBJECT('order', 16, 'type', 'TEXT_SPEECH', 'text', 'We use the structure: "Would you like ...?" when we give food to someone.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=We+use+the+structure+Would+you+like+when+we+give+food+to+someone.&type=2'),
    JSON_OBJECT('order', 17, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grammar_part2_6.webp'),
    JSON_OBJECT('order', 18, 'type', 'EXPLANATION', 'text', 'In this picture, someone is giving sausages to the boy.'),
    JSON_OBJECT('order', 19, 'type', 'EXPLANATION', 'text', '→ So that person says: "Would you like some sausages?"\nThe boy wants sausages, so he says: "Yes, please."'),
    JSON_OBJECT('order', 20, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grammar_part2_7.webp'),
    JSON_OBJECT('order', 21, 'type', 'EXPLANATION', 'text', 'In this picture, someone is giving meatballs to the boy.'),
    JSON_OBJECT('order', 22, 'type', 'EXPLANATION', 'text', '→ So that person says: "Would you like some meatballs?"\nThe boy doesn''t want meatballs, so he says: "No, thank you".'),
    JSON_OBJECT('order', 23, 'type', 'TEXT_SPEECH', 'text', 'Look at the picture, listen and choose the correct answer:', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Look+at+the+picture,+listen+and+choose+the+correct+answer&type=2'),
    JSON_OBJECT('order', 24, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grammar_part2_8.webp'),
    JSON_OBJECT('order', 25, 'type', 'QUESTION',    'text', 'Would you like some sausages? - No, [].', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Would+you+like+some+sausages%3F+-+No,+thank+you.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','thank you','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','please','is_correct',FALSE))),
    JSON_OBJECT('order', 26, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grammar_part2_9.webp'),
    JSON_OBJECT('order', 27, 'type', 'QUESTION',    'text', '[] some juice? - Yes, please.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Would+you+like+some+juice%3F+-+Yes,+please.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Would you like','is_correct',TRUE), JSON_OBJECT('id','opt_2','text','Have you got','is_correct',FALSE))),
    JSON_OBJECT('order', 28, 'type', 'IMAGE',       'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/grammar_part2_10.webp'),
    JSON_OBJECT('order', 29, 'type', 'QUESTION',    'text', 'Would you like some grapes? - [].', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Would+you+like+some+grapes%3F+-+Yes,+please.&type=2', 'options', JSON_ARRAY(JSON_OBJECT('id','opt_1','text','Here you are.','is_correct',FALSE), JSON_OBJECT('id','opt_2','text','Yes, please.','is_correct',TRUE)))
  )
),
 'Grammar: Would Like & Can I Have', @part_food_drink_2);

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
  'title', 'Fill in Blank: Would Like',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', '[] you like some lemonade? - No, thank you.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_would_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Would+you+like+some+lemonade%3F+-+No%2C+thank+you.&type=2',
      'answer', 'Would',
      'distractors', JSON_ARRAY('Have')
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', '[] I have an apple, please? - Yes, here you are.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_can_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+have+an+apple%2C+please%3F+-+Yes%2C+here+you+are.&type=2',
      'answer', 'Can',
      'distractors', JSON_ARRAY('Would')
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Would you [] some grapes? - No, thank you.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_like_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Would+you+like+some+grapes%3F+-+No%2C+thank+you.&type=2',
      'answer', 'like',
      'distractors', JSON_ARRAY('have')
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', '[] a mango, please? - Here you are.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_can_i_have_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+have+a+mango%2C+please%3F+-+Here+you+are.&type=2',
      'answer', 'Can I have',
      'distractors', JSON_ARRAY('Do you like')
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Can I have some bread, please? []',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_sorry_we_havent_got_any_bread.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+have+some+bread%2C+please%3F+-+Sorry%2C+we+haven%27t+got+any+bread.&type=2',
      'answer', 'Sorry, we haven''t got any bread.',
      'distractors', JSON_ARRAY('Yes, thank you.')
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Would you [] some meatballs? - No, thank you.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_like_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Would+you+like+some+meatballs%3F+-+No%2C+thank+you.&type=2',
      'answer', 'like',
      'distractors', JSON_ARRAY('have')
    ),
    JSON_OBJECT(
      'order', 7,
      'sentence', 'Can I have some [], please? - Yes, here you are.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_beans.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+have+some+beans%2C+please%3F+-+Yes%2C+here+you+are.&type=2',
      'answer', 'beans',
      'distractors', JSON_ARRAY('salad')
    ),
    JSON_OBJECT(
      'order', 8,
      'sentence', '[] you like some meat? - Yes, please.',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_would_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Would+you+like+some+meat%3F+-+Yes%2C+please.&type=2',
      'answer', 'Would',
      'distractors', JSON_ARRAY('Can')
    ),
    JSON_OBJECT(
      'order', 9,
      'sentence', 'Would you like a banana? - []',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_no_thank_you.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Would+you+like+a+banana%3F+-+No%2C+thank+you.&type=2',
      'answer', 'No, thank you.',
      'distractors', JSON_ARRAY('No, please.')
    ),
    JSON_OBJECT(
      'order', 10,
      'sentence', '[] I have some water, please?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_can_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+have+some+water%2C+please%3F&type=2',
      'answer', 'Can',
      'distractors', JSON_ARRAY('Would')
    ),
    JSON_OBJECT(
      'order', 11,
      'sentence', 'I''ve got mangoes here. - Great, [] one mango?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_can_i_have_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=I%27ve+got+mangoes+here.+-+Great%2C+can+I+have+one+mango%3F&type=2',
      'answer', 'can I have',
      'distractors', JSON_ARRAY('would I like')
    ),
    JSON_OBJECT(
      'order', 12,
      'sentence', 'Have you got some fruit? - Yes, I have. [] some grapes or oranges?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/fill_in_blank_would_you_like.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Have+you+got+some+fruit%3F+-+Yes%2C+I+have.+Would+you+like+some+grapes+or+oranges%3F&type=2',
      'answer', 'Would you like',
      'distractors', JSON_ARRAY('Can I have')
    )
  )
),
 'Fill in Blank: Would Like', @part_food_drink_2);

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
  'title', 'Re-order Sentence: Food & Drink Questions',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'sentence', 'Would you like some lemonade?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/re_order_part3_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Would+you+like+some+lemonade%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'Do you like mangoes?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/re_order_part3_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Do+you+like+mangoes%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Can I have some chocolate, please?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/re_order_part3_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+have+some+chocolate%2C+please%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Does Grandpa like grapes?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/re_order_part3_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Does+Grandpa+like+grapes%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'What do you like?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/re_order_part3_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+do+you+like%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Can I have some beans, please?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/re_order_part3_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+have+some+beans%2C+please%3F&type=2'
    )
  )
),
 'Re-order Sentence: Food & Drink Questions', @part_food_drink_2);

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
      'sentence', 'Would you like some lemonade?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/speaking_part2_1.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Would+you+like+some+lemonade%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 2,
      'sentence', 'Can I have an apple, please?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/speaking_part2_2.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+have+an+apple%2C+please%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 3,
      'sentence', 'Would you like some grapes?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/speaking_part2_3.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Would+you+like+some+grapes%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 4,
      'sentence', 'Can I have a mango, please?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/speaking_part2_4.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+have+a+mango%2C+please%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 5,
      'sentence', 'Can I have some bread, please?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/speaking_part2_5.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+have+some+bread%2C+please%3F&type=2'
    ),
    JSON_OBJECT(
      'order', 6,
      'sentence', 'Would you like some meatballs?',
      'image_url', 'https://minhchau-22662231-bucket.s3.ap-southeast-1.amazonaws.com/session-items/FoodAndDrink/speaking_part2_6.webp',
      'audio_url', 'https://dict.youdao.com/dictvoice?audio=Would+you+like+some+meatballs%3F&type=2'
    )
  )
),
 'Speaking Sentence: Food & Drink', @part_food_drink_2);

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
  'title', 'Conversation: Would Like',
  'items', JSON_ARRAY(
    JSON_OBJECT(
      'order', 1,
      'question', JSON_OBJECT('type', 'question', 'text', 'Can I have some apples, please?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+have+some+apples%2C+please%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Sorry, I haven''t got any apples.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Sorry%2C+I+haven%27t+got+any+apples.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, you have.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+you+have.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 2,
      'question', JSON_OBJECT('type', 'question', 'text', 'Would you like some oranges?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Would+you+like+some+oranges%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, please.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+please.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Here you are.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Here+you+are.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 3,
      'question', JSON_OBJECT('type', 'question', 'text', 'Here you are.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Here+you+are.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Can I have some cake?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Can+I+have+some+cake%3F&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Do I like some cake?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Do+I+like+some+cake%3F&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 4,
      'question', JSON_OBJECT('type', 'question', 'text', 'No, thank you.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+thank+you.&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Would you like some sausages?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Would+you+like+some+sausages%3F&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'What do you like?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=What+do+you+like%3F&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 5,
      'question', JSON_OBJECT('type', 'question', 'text', 'Would you like some lemonade?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Would+you+like+some+lemonade%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'No, thank you. I don''t like lemonade.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=No%2C+thank+you.+I+don%27t+like+lemonade.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, I''m sorry.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+I%27m+sorry.&type=2', 'is_correct', FALSE)
      )
    ),
    JSON_OBJECT(
      'order', 6,
      'question', JSON_OBJECT('type', 'question', 'text', 'I don''t like burgers. Can I have some bread?', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=I+don%27t+like+burgers.+Can+I+have+some+bread%3F&type=2'),
      'answer',   JSON_OBJECT('type', 'answer',   'text', 'Yes, here you are.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+here+you+are.&type=2', 'is_correct', TRUE),
      'distractors', JSON_ARRAY(
        JSON_OBJECT('type', 'distractor', 'text', 'Yes, please.', 'audio_url', 'https://dict.youdao.com/dictvoice?audio=Yes%2C+please.&type=2', 'is_correct', FALSE)
      )
    )
  )
),
 'Conversation: Would Like', @part_food_drink_2);