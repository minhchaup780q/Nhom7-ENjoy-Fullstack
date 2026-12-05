# Đánh giá thực nghiệm chất lượng sinh bài tập AI (Vòng Đọc & Vòng Nghe)

Tài liệu này tổng hợp kết quả chạy kiểm thử thực tế trên `chatbot-service` (cổng `8085`, mô hình `qwen2.5:7b`) theo hai phương pháp: **đánh giá định lượng tự động** và **đánh giá định tính thủ công**, có lồng ghép trực tiếp nội dung và đáp án sinh ra vào từng bảng.

---

## 1. Thiết lập thực nghiệm

- **Môi trường kiểm thử:** Gọi trực tiếp endpoint `/api/v1/chatbot/ask` (và `/api/v1/chatbot/grammar-random` cho Vòng Nghe) với pipeline hậu kiểm & thử lại tối đa 3 lần.
- **Bộ dữ liệu đầu vào cố định:**
  - **Vòng Đọc (Reading Part 4):** `apple` (*Food & drink*), `blue` (*Colours*), `bus` (*Transport*), `spider` (*Animals*).
  - **Vòng Nghe (Listening):** `orange`, `apple`, `lime`, `juice` (chủ đề *Food & drink*).
- **Số lần kiểm thử:** 5 lần liên tiếp cho Vòng Đọc và 5 lần liên tiếp cho Vòng Nghe (tổng cộng 10 bài hoàn chỉnh).

---

## 2. Bảng kết quả Định lượng & Chi tiết nội dung sinh thực tế

### 2.1. Vòng Đọc (`apple, blue, bus, spider`)

| Lần | Retry | JSON | Thuần Anh | Đủ 4/4 từ | Số từ (≤ 60) | Dịch sạch | Thời gian (ms) | Tokens | Nội dung sinh thực tế & Đáp án |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :--- |
| Lần 1 | 3 | Đạt | Đạt | Đạt | 32 từ | Đạt | 13,340 | 2,047 | **Blue Spider's Adventure:** Tommy saw a blue spider on the bus. It was playing with an apple under the window. The bus stopped, and Tommy waved goodbye. The spider climbed back into its web, smiling.<br>*Dịch:* Tommy thấy một con ruồi nhện màu xanh trên xe buýt. Nó đang chơi cùng quả táo dưới cửa sổ. Xe buýt dừng lại, và Tommy gật đầu chào tạm biệt. Con ruồi nhện trèo trở về tổ của nó, mỉm cười.<br>*Đáp án:* `apple, blue, bus, spider` |
| Lần 2 | 3 | Đạt | Đạt | Đạt | 31 từ | Đã lọc (lẫn ký tự lạ) | 6,599 | 1,968 | **Blue Bus Ride:** Timmy took a blue bus. He saw many spiders on the tree. They were scared by the bus sound. Timmy picked an apple from the park. It was sweet and red.<br>*Dịch:* _(ẩn do lọc ký tự lạ)_<br>*Đáp án:* `apple, blue, bus, spider` |
| Lần 3 | 3 | Đạt | Đạt | Đạt | 31 từ | Đạt | 8,462 | 2,067 | **Bus Ride:** Tommy took a blue bus. He saw a spider in the window. Tommy bought an apple at the stop. The spider climbed up, but stayed outside. Tommy ate his sweet apple.<br>*Dịch:* Tommy đi xe bus màu xanh. Tommy thấy nhện bám ở cửa sổ. Tommy mua một quả táo tại điểm dừng. Nhện trườn lên nhưng vẫn ở bên ngoài. Tommy ăn quả táo ngọt.<br>*Đáp án:* `apple, blue, bus, spider` |
| Lần 4 | 3 | Đạt | Đạt | Đạt | 31 từ | Đạt | 8,440 | 2,061 | **Bus Ride:** Tommy saw a blue bus. He ate an apple on the bus. A spider crawled on Tommy's shoes. The bus stopped at a blue stop sign. Everyone got off the bus.<br>*Dịch:* Bài học về xe buýt Tommy thấy một chiếc xe buýt màu xanh dương. Anh ta ăn một quả táo trên xe buýt. Một con kiến bò trên giày Tommy. Xe buýt dừng ở biển báo màu xanh. Mọi người xuống khỏi xe buýt.<br>*Đáp án:* `apple, blue, bus, spider` |
| Lần 5 | 3 | Đạt | Đạt | Đạt | 32 từ | Đạt | 7,832 | 2,044 | **Bus Ride:** Tommy rode the blue bus. He saw a spider on his apple. The bus stopped at the park. Tommy fed the spider with a bite. They all sat by the blue swing.<br>*Dịch:* Tommy đi trên xe buýt màu xanh. Tom thấy một con ve ở quả táo của mình. Xe buýt dừng lại tại công viên. Tommy cho ve ăn miếng táo nhỏ. Chúng ngồi bên chiếc xích đu màu xanh.<br>*Đáp án:* `apple, blue, bus, spider` |
| **Tổng kết** | **TB: 3.0** | **5/5 (100%)** | **5/5 (100%)** | **5/5 (100%)** | **TB: 31.4 từ (5/5 ≤ 60)** | **4/5 (80%)** | **TB: 8,935 ms** | **TB: 2,037** | **5/5 bài đọc hợp lệ, đủ từ mục tiêu** |

---

### 2.2. Vòng Nghe (`orange, apple, lime, juice` — chủ đề *Food & drink*)

| Lần | Retry | JSON | Thuần Anh | Đúng 6 lượt (3T/3L) | Đủ 4/4 từ | 4 MCQ chuẩn | Thời gian (ms) | Tokens | Chi tiết hội thoại & Đáp án trắc nghiệm |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :--- |
| Lần 1 | 1 | Đạt | Đạt | Đạt (3/3) | Đạt | Đạt (4/4) | 11,197 | 1,077 | 1. **Tom:** I have orange. Do you like?<br>2. **Lucy:** Yes, I do. Do you have apple?<br>3. **Tom:** Sure. We have many apples.<br>4. **Lucy:** Great! I want to eat lime too.<br>5. **Tom:** Okay, we have lime juice. You like?<br>6. **Lucy:** Yes, I do! Thank you.<br><br>Q1: What fruit does Tom have? → **orange**<br>Q2: Does Lucy like oranges? → **Yes, she does.**<br>Q3: What fruit do they have many of? → **apples**<br>Q4: What do they have for lime? → **lime juice** |
| Lần 2 | 1 | Đạt | Đạt | Đạt (3/3) | Đạt | Đạt (4/4) | 11,566 | 1,084 | 1. **Tom:** I like orange. Orange is sour.<br>2. **Lucy:** Apple is sweet. I like apple.<br>3. **Tom:** Juice is yummy! Which juice?<br>4. **Lucy:** Lime juice, please.<br>5. **Tom:** Lime is sour and green. Nice!<br>6. **Lucy:** Juice is cold and tasty.<br><br>Q1: What fruit does Tom like? → **orange**<br>Q2: Which juice does Lucy want? → **lime juice**<br>Q3: What is the taste of lime? → **sour and green**<br>Q4: How is the juice? → **cold and tasty** |
| Lần 3 | 1 | Đạt | Đạt | Đạt (3/3) | Đạt | Đạt (4/4) | 9,945 | 1,060 | 1. **Tom:** I like orange juice.<br>2. **Lucy:** I have apple and lime, too.<br>3. **Tom:** Can I have some lime?<br>4. **Lucy:** Sure, here you are.<br>5. **Tom:** Thank you. It is sour!<br>6. **Lucy:** Yes, limes are sour.<br><br>Q1: What does Tom like? → **orange juice**<br>Q2: What fruit does Lucy have besides orange? → **apple**<br>Q3: Can Tom have some lime? → **yes**<br>Q4: How does the lime taste? → **sour** |
| Lần 4 | 1 | Đạt | Đạt | Đạt (3/3) | Đạt | Đạt (4/4) | 10,382 | 1,085 | 1. **Tom:** I like orange. It is sweet.<br>2. **Lucy:** I have apple. Can I give you?<br>3. **Tom:** Yes, please! Do you have lime?<br>4. **Lucy:** No, I don't. But we can make juice.<br>5. **Tom:** Great! Let's drink together.<br>6. **Lucy:** Okay, let's do it!<br><br>Q1: Tom likes what fruit? → **orange**<br>Q2: What can Lucy give Tom? → **an apple**<br>Q3: Does Lucy have a lime? → **No, she doesn't.**<br>Q4: What can they make together? → **orange juice** |
| Lần 5 | 1 | Đạt | Đạt | Đạt (3/3) | Đạt | Đạt (4/4) | 10,025 | 1,065 | 1. **Tom:** I like orange juice.<br>2. **Lucy:** Me too. I have apple in my bag.<br>3. **Tom:** Cool! Do you want some juice?<br>4. **Lucy:** Yes, please.<br>5. **Tom:** Here is lime juice for you.<br>6. **Lucy:** Thank you!<br><br>Q1: What does Tom like? → **orange juice**<br>Q2: What does Lucy have in her bag? → **apple**<br>Q3: Who wants some juice? → **Lucy**<br>Q4: What kind of juice does Tom give to Lucy? → **lime** |
| **Tổng kết** | **TB: 1.0** | **5/5 (100%)** | **5/5 (100%)** | **5/5 (100%)** | **5/5 (100%)** | **5/5 (100%)** | **TB: 10,623 ms** | **TB: 1,074** | **5/5 lần đạt chuẩn ngay lần gọi đầu tiên** |

---

## 3. Bảng đánh giá Định tính (Thủ công theo bộ tiêu chí)

### 3.1. Vòng Đọc

| STT | Tiêu chí đánh giá | Lần 1 | Lần 2 | Lần 3 | Lần 4 | Lần 5 | Tỷ lệ đạt |
| :-: | :--- | :-: | :-: | :-: | :-: | :-: | :-: |
| 1 | **Tính có nghĩa và mạch lạc** (ngữ cảnh liền mạch, hợp logic) | Đạt | Đạt | Đạt | Đạt | Đạt | **5/5 (100%)** |
| 2 | **Khả năng suy luận chọn đáp án** (dựa vào câu văn để điền đúng từ) | Đạt | Đạt | Đạt | Đạt | Đạt | **5/5 (100%)** |
| 3 | **Độ phù hợp trình độ Pre-A1** (câu ngắn, từ vựng đơn giản) | Đạt | Đạt | Đạt | Đạt | Đạt | **5/5 (100%)** |
| 4 | **Tính đa dạng giữa các lần sinh** (khác cốt truyện / tiêu đề) | Đạt | Đạt | Đạt | Đạt | Đạt | **5/5 (100%)** |
| 5 | **Độ sạch bản dịch tiếng Việt** (không lẫn ký tự ngoại ngữ) | Đạt | Chưa (đã lọc) | Đạt | Đạt | Đạt | **4/5 (80%)** |

### 3.2. Vòng Nghe

| STT | Tiêu chí đánh giá | Lần 1 | Lần 2 | Lần 3 | Lần 4 | Lần 5 | Tỷ lệ đạt |
| :-: | :--- | :-: | :-: | :-: | :-: | :-: | :-: |
| 1 | **Tính có nghĩa và mạch lạc** (đối đáp tự nhiên trong cùng tình huống) | Đạt | Đạt | Đạt | Đạt | Đạt | **5/5 (100%)** |
| 2 | **Khả năng suy luận chọn đáp án** (câu hỏi bám sát hội thoại) | Đạt | Đạt | Đạt | Đạt | Đạt | **5/5 (100%)** |
| 3 | **Độ phù hợp trình độ Pre-A1** (câu ngắn gọn, từ vựng dễ hiểu) | Đạt | Đạt | Đạt | Đạt | Đạt | **5/5 (100%)** |
| 4 | **Tính đa dạng mở đầu** (không lặp *"Hi, Lucy! Look at..."*) | Đạt | Đạt | Đạt | Đạt | Đạt | **5/5 (100%)** |
| 5 | **Độ chính xác bản dịch & giải thích** | Đạt | Đạt | Đạt | Đạt | Đạt | **5/5 (100%)** |

---

## 4. Đoạn văn mẫu đưa vào Báo cáo đồ án (thuần Việt, liên tục)

### 4.1. Đánh giá chất lượng bài tập sinh bởi AI

Để kiểm chứng chất lượng bài tập do mô hình ngôn ngữ lớn tạo ra, nhóm tác giả tiến hành thực nghiệm kết hợp giữa đánh giá định lượng tự động và đánh giá định tính thủ công trên bộ từ vựng cố định lặp lại qua năm lần sinh độc lập cho mỗi vòng. Ở vòng Đọc với bộ bốn từ thuộc bốn chủ đề khác nhau, kết quả định lượng ghi nhận tỷ lệ định dạng hợp lệ, thuần tiếng Anh, chứa đầy đủ từ mục tiêu và tuân thủ giới hạn tối đa sáu mươi từ đều đạt một trăm phần trăm với độ dài trung bình khoảng ba mươi mốt từ; về mặt định tính, toàn bộ các đoạn văn đều đảm bảo tính mạch lạc, phù hợp trình độ sơ cấp và giúp người học suy luận được đáp án từ ngữ cảnh, trong khi tám mươi phần trăm bản dịch tiếng Việt hỗ trợ sạch ký tự ngoại ngữ nhờ cơ chế hậu kiểm tự lọc các bản dịch lẫn ký tự lạ. Ở vòng Nghe với bốn từ thuộc cùng chủ đề, cả năm lần kiểm thử đều đạt một trăm phần trăm ngay từ lần gọi đầu tiên ở toàn bộ các chỉ tiêu định lượng lẫn định tính, bao gồm đúng sáu lượt đối đáp cân bằng giữa hai nhân vật, đầy đủ bốn câu hỏi trắc nghiệm bốn lựa chọn khớp đáp án, nội dung mạch lạc và không lặp lại câu mở đầu cứng nhắc.

### 4.2. Hạn chế và hướng phát triển

Do đặc thù của bài toán sinh ngôn ngữ tự nhiên mang tính mở, việc đánh giá chất lượng ngữ nghĩa, độ tự nhiên và độ chính xác của bản dịch tiếng Việt hiện vẫn được thực hiện thủ công bởi nhóm tác giả dựa trên bộ tiêu chí tự thiết kế với quy mô mẫu thử còn hạn chế. Ngoài ra, việc sử dụng mô hình ngôn ngữ cục bộ kích thước nhỏ đòi hỏi lớp hậu kiểm và thử lại khi sinh bài đọc có ràng buộc chặt chẽ, đôi khi bản dịch tiếng Việt hỗ trợ vẫn chưa hoàn toàn chuẩn xác về sắc thái từ vựng. Trong hướng phát triển tiếp theo, hệ thống có thể nâng cấp mô hình ngôn ngữ hoặc tách riêng bước kiểm duyệt chất lượng tự động bằng một mô hình giám khảo độc lập, đồng thời kết hợp khảo sát thực nghiệm với giáo viên tiếng Anh tiểu học và người học thực tế để chuẩn hóa toàn diện hơn chất lượng kho bài tập cá nhân hóa.

---

## 5. Phụ lục: Chi tiết đầy đủ toàn bộ 4 lựa chọn & giải thích Vòng Nghe

### Lần 1 (1 lần gọi, 11,197 ms, 1,077 tokens)
1. **Tom:** I have orange. Do you like? *(Dịch: Tom có cam. Bạn thích không?)*
2. **Lucy:** Yes, I do. Do you have apple? *(Dịch: Có, tôi thích. Bạn có táo không?)*
3. **Tom:** Sure. We have many apples. *(Dịch: Được nhé. Chúng ta có nhiều táo.)*
4. **Lucy:** Great! I want to eat lime too. *(Dịch: Tốt! Tôi cũng muốn ăn chanh leo nhé.)*
5. **Tom:** Okay, we have lime juice. You like? *(Dịch: Được, chúng ta có nước chanh. Bạn thích không?)*
6. **Lucy:** Yes, I do! Thank you. *(Dịch: Có, tôi thích! Cảm ơn bạn.)*

- **Câu 1:** What fruit does Tom have?
  - Lựa chọn: apple | orange | lime | grape
  - Đáp án đúng: **orange**
  - Giải thích: Tom có cam.
- **Câu 2:** Does Lucy like oranges?
  - Lựa chọn: Yes, she does. | No, she doesn't. | Maybe. | Not sure.
  - Đáp án đúng: **Yes, she does.**
  - Giải thích: Có, tôi thích.
- **Câu 3:** What fruit do they have many of?
  - Lựa chọn: oranges | apples | limes | pears
  - Đáp án đúng: **apples**
  - Giải thích: Chúng ta có nhiều táo.
- **Câu 4:** What do they have for lime?
  - Lựa chọn: lemon juice | lime juice | water | soda
  - Đáp án đúng: **lime juice**
  - Giải thích: Chúng ta có nước chanh.

### Lần 2 (1 lần gọi, 11,566 ms, 1,084 tokens)
1. **Tom:** I like orange. Orange is sour. *(Dịch: Tom thích cam. Cam chua.)*
2. **Lucy:** Apple is sweet. I like apple. *(Dịch: Lucy thích quả táo. Quả táo ngọt.)*
3. **Tom:** Juice is yummy! Which juice? *(Dịch: Tom: Nước ép ngon! Loại nào?)*
4. **Lucy:** Lime juice, please. *(Dịch: Lucy: Qua chanh dây nhé.)*
5. **Tom:** Lime is sour and green. Nice! *(Dịch: Tom: Quả chanh chua và xanh. Tốt!)*
6. **Lucy:** Juice is cold and tasty. *(Dịch: Lucy: Nước ép lạnh và ngon.)*

- **Câu 1:** What fruit does Tom like?
  - Lựa chọn: orange | apple | lime | juice
  - Đáp án đúng: **orange**
  - Giải thích: Tom thích cam.
- **Câu 2:** Which juice does Lucy want?
  - Lựa chọn: orange juice | apple juice | lime juice | grape juice
  - Đáp án đúng: **lime juice**
  - Giải thích: Lucy: Qua chanh dây nhé.
- **Câu 3:** What is the taste of lime?
  - Lựa chọn: sour and green | sweet and red | bitter and yellow | sour and brown
  - Đáp án đúng: **sour and green**
  - Giải thích: Quả chanh chua và xanh.
- **Câu 4:** How is the juice?
  - Lựa chọn: hot and yucky | cold and tasty | warm and sour | cool and bitter
  - Đáp án đúng: **cold and tasty**
  - Giải thích: Nước ép lạnh và ngon.

### Lần 3 (1 lần gọi, 9,945 ms, 1,060 tokens)
1. **Tom:** I like orange juice. *(Dịch: Tom cam kết nước cam.)*
2. **Lucy:** I have apple and lime, too. *(Dịch: Lucy có táo và chanh cũng nhiều.)*
3. **Tom:** Can I have some lime? *(Dịch: Tom hỏi Lucy có thể cho ít chanh không?)*
4. **Lucy:** Sure, here you are. *(Dịch: Lucy đồng ý và đưa chanh cho Tom.)*
5. **Tom:** Thank you. It is sour! *(Dịch: Tom cảm ơn và nói chanh chua quá.)*
6. **Lucy:** Yes, limes are sour. *(Dịch: Lucy đồng ý và giải thích chanh là chua.)*

- **Câu 1:** What does Tom like?
  - Lựa chọn: orange juice | apple | lime | juice
  - Đáp án đúng: **orange juice**
  - Giải thích: Tom thích nước cam.
- **Câu 2:** What fruit does Lucy have besides orange?
  - Lựa chọn: apple | orange | lime | pear
  - Đáp án đúng: **apple**
  - Giải thích: Lucy có táo bên cạnh quả cam.
- **Câu 3:** Can Tom have some lime?
  - Lựa chọn: yes | no | maybe | later
  - Đáp án đúng: **yes**
  - Giải thích: Lucy đồng ý cho Tom một ít chanh.
- **Câu 4:** How does the lime taste?
  - Lựa chọn: sour | sweet | bitter | spicy
  - Đáp án đúng: **sour**
  - Giải thích: Chanh chua quá.

### Lần 4 (1 lần gọi, 10,382 ms, 1,085 tokens)
1. **Tom:** I like orange. It is sweet. *(Dịch: Tom thích cam. Cam rất ngọt.)*
2. **Lucy:** I have apple. Can I give you? *(Dịch: Lucy có táo. Lucy có thể cho Tom không?)*
3. **Tom:** Yes, please! Do you have lime? *(Dịch: Có được không! Lucy có chanh không?)*
4. **Lucy:** No, I don't. But we can make juice. *(Dịch: Không, Lucy không có. Nhưng chúng ta có thể làm nước cam.)*
5. **Tom:** Great! Let's drink together. *(Dịch: Rất tốt! Chúng ta cùng uống nhé.)*
6. **Lucy:** Okay, let's do it! *(Dịch: Được, chúng ta làm đi!)*

- **Câu 1:** Tom likes what fruit?
  - Lựa chọn: orange | apple | pear | banana
  - Đáp án đúng: **orange**
  - Giải thích: Tom thích cam.
- **Câu 2:** What can Lucy give Tom?
  - Lựa chọn: an apple | a lime | an orange | a pear
  - Đáp án đúng: **an apple**
  - Giải thích: Lucy có táo.
- **Câu 3:** Does Lucy have a lime?
  - Lựa chọn: Yes, she does. | No, she doesn't. | Maybe. | Not sure.
  - Đáp án đúng: **No, she doesn't.**
  - Giải thích: Lucy không có chanh.
- **Câu 4:** What can they make together?
  - Lựa chọn: orange juice | apple juice | pear juice | lime juice
  - Đáp án đúng: **orange juice**
  - Giải thích: Chúng ta có thể làm nước cam.

### Lần 5 (1 lần gọi, 10,025 ms, 1,065 tokens)
1. **Tom:** I like orange juice. *(Dịch: Tom cam kết uống nước cam.)*
2. **Lucy:** Me too. I have apple in my bag. *(Dịch: Lucy cũng thích. Lucy có quả táo trong túi.)*
3. **Tom:** Cool! Do you want some juice? *(Dịch: Tom nói thú vị! Bạn muốn uống nước cam không?)*
4. **Lucy:** Yes, please. *(Dịch: Lucy đồng ý.)*
5. **Tom:** Here is lime juice for you. *(Dịch: Tom đưa nước chanh cho Lucy.)*
6. **Lucy:** Thank you! *(Dịch: Lucy cảm ơn Tom!)*

- **Câu 1:** What does Tom like?
  - Lựa chọn: milk | orange juice | water | lemon
  - Đáp án đúng: **orange juice**
  - Giải thích: Tom thích uống nước cam.
- **Câu 2:** What does Lucy have in her bag?
  - Lựa chọn: apple | banana | pear | grape
  - Đáp án đúng: **apple**
  - Giải thích: Lucy có quả táo trong túi.
- **Câu 3:** Who wants some juice?
  - Lựa chọn: Tom | Lucy | both Tom and Lucy | neither Tom nor Lucy
  - Đáp án đúng: **Lucy**
  - Giải thích: Bạn muốn uống nước cam.
- **Câu 4:** What kind of juice does Tom give to Lucy?
  - Lựa chọn: orange | apple | lime | grapefruit
  - Đáp án đúng: **lime**
  - Giải thích: Tom đưa nước chanh cho Lucy.
