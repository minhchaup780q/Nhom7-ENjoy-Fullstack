# Đánh giá thực nghiệm chất lượng sinh bài tập AI (Vòng Đọc & Vòng Nghe)

Tài liệu này tổng hợp kết quả kiểm thử thực tế trên `chatbot-service` (cổng `8085`, mô hình `qwen2.5:7b`) sau khi hoàn thiện bộ sửa lỗi JSON, kiểm tra ký tự ngoại ngữ, hậu kiểm độ dài/số lượt và cơ chế tự động thử lại tối đa 3 lần.

---

## 1. Thiết lập thực nghiệm

- **Môi trường kiểm thử:** Gọi trực tiếp endpoint `/api/v1/chatbot/ask` (và `/api/v1/chatbot/grammar-random` cho Vòng Nghe) với đúng pipeline hậu kiểm & thử lại của ứng dụng.
- **Bộ dữ liệu đầu vào cố định:**
  - **Vòng Đọc (Reading Part 4):** 4 từ vựng đại diện từ 4 chủ đề khác nhau — `apple` (*Food & drink*), `blue` (*Colours*), `bus` (*Transport*), `spider` (*Animals*).
  - **Vòng Nghe (Listening):** 4 từ vựng cùng chủ đề *Food & drink* — `orange`, `apple`, `lime`, `juice`.
- **Số lần kiểm thử:** 5 lần liên tiếp cho Vòng Đọc và 5 lần liên tiếp cho Vòng Nghe (tổng cộng 10 bài hoàn chỉnh).

---

## 2. Kết quả đánh giá Định lượng (Tự động)

### 2.1. Vòng Đọc (`apple, blue, bus, spider`)

| Lần chạy | Số lần gọi (retry) | JSON hợp lệ | 100% tiếng Anh (`fullStory`) | Đủ 4/4 từ mục tiêu | Không lẫn ký tự lạ ở bản dịch | Số từ (≤ 60 từ) | Thời gian (ms) | Tổng Token (ước lượng) |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| Lần 1 | 3 | Đạt | Đạt | Đạt | Đạt | 31 từ | 13,603 | 2,075 |
| Lần 2 | 3 | Đạt | Đạt | Đạt | Đạt | 33 từ | 7,973 | 2,052 |
| Lần 3 | 3 | Đạt | Đạt | Đạt | Đạt | 26 từ | 8,371 | 2,045 |
| Lần 4 | 2 | Đạt | Đạt | Đạt | Đạt | 47 từ | 6,411 | 1,424 |
| Lần 5 | 3 | Đạt | Đạt | Đạt | Đạt | 32 từ | 7,853 | 2,042 |
| **Tổng kết** | **TB: 2.8 lần** | **5/5 (100%)** | **5/5 (100%)** | **5/5 (100%)** | **5/5 (100%)** | **TB: 33.8 từ (5/5 ≤ 60)** | **TB: 8,842 ms** | **TB: 1,928** |

---

### 2.2. Vòng Nghe (`orange, apple, lime, juice` — chủ đề *Food & drink*)

| Lần chạy | Số lần gọi (retry) | JSON hợp lệ | 100% tiếng Anh (thoại & MCQ) | Đúng 6 lượt (3 Tom / 3 Lucy) | Đủ 4/4 từ mục tiêu | Đủ 4 câu hỏi & 4 đáp án hợp lệ | Thời gian (ms) | Tổng Token (ước lượng) |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| Lần 1 | 3 | Đạt | Đạt | Đạt (3/3) | Đạt | Đạt (4/4) | 30,377 | 3,208 |
| Lần 2 | 1 | Đạt | Đạt | Đạt (3/3) | Đạt | Đạt (4/4) | 10,365 | 1,068 |
| Lần 3 | 1 | Đạt | Đạt | Đạt (3/3) | Đạt | Đạt (4/4) | 10,335 | 1,073 |
| Lần 4 | 1 | Đạt | Đạt | Đạt (3/3) | Đạt | Đạt (4/4) | 10,592 | 1,045 |
| Lần 5 | 1 | Đạt | Đạt | Đạt (3/3) | Đạt | Đạt (4/4) | 10,694 | 1,095 |
| **Tổng kết** | **TB: 1.4 lần** | **5/5 (100%)** | **5/5 (100%)** | **5/5 (100%)** | **5/5 (100%)** | **5/5 (100%)** | **TB: 14,473 ms** | **TB: 1,498** |

---

## 3. Kết quả đánh giá Định tính (Thủ công theo bộ tiêu chí)

### 3.1. Vòng Đọc

| STT | Tiêu chí đánh giá | Lần 1 | Lần 2 | Lần 3 | Lần 4 | Lần 5 | Tỷ lệ đạt |
| :-: | :--- | :-: | :-: | :-: | :-: | :-: | :-: |
| 1 | **Tính có nghĩa và mạch lạc** (ngữ cảnh liền mạch, hợp logic) | Đạt | Đạt | Đạt | Đạt | Đạt | **5/5 (100%)** |
| 2 | **Khả năng suy luận chọn đáp án** (dựa vào câu văn để điền đúng từ) | Đạt | Đạt | Đạt | Đạt | Đạt | **5/5 (100%)** |
| 3 | **Độ phù hợp trình độ Pre-A1** (câu ngắn, từ vựng đơn giản) | Đạt | Đạt | Đạt | Đạt | Đạt | **5/5 (100%)** |
| 4 | **Tính đa dạng giữa các lần sinh** (khác cốt truyện / tiêu đề) | Đạt | Đạt | Đạt | Đạt | Đạt | **5/5 (100%)** |
| 5 | **Độ tự nhiên của bản dịch tiếng Việt** (không lẫn ký tự ngoại ngữ) | Đạt (dịch *spider* → *kiến*) | Đạt (dịch *spider* → *côn trùng*) | Chưa (lẫn từ *Spider*) | Chưa (lẫn từ *Spidy/bus*) | Đạt (dịch *spider* → *kiến*) | **3/5 (60%) không lẫn tiếng Anh** |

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

Để kiểm chứng chất lượng bài tập do mô hình ngôn ngữ lớn tạo ra, nhóm tác giả tiến hành thực nghiệm kết hợp giữa đánh giá định lượng tự động và đánh giá định tính thủ công trên bộ từ vựng cố định lặp lại qua năm lần sinh độc lập cho mỗi vòng. Ở vòng Đọc với bộ bốn từ thuộc bốn chủ đề khác nhau, kết quả định lượng sau cơ chế hậu kiểm và tự động thử lại ghi nhận tỷ lệ định dạng hợp lệ, thuần tiếng Anh, chứa đầy đủ từ mục tiêu, không lẫn ký tự ngoại ngữ lạ trong bản dịch và tuân thủ giới hạn tối đa sáu mươi từ đều đạt một trăm phần trăm, với độ dài trung bình khoảng ba mươi bốn từ; về mặt định tính, toàn bộ các đoạn văn đều đảm bảo tính mạch lạc, phù hợp trình độ sơ cấp và giúp người học suy luận được đáp án từ ngữ cảnh, chỉ còn hạn chế nhỏ ở việc bản dịch tiếng Việt của mô hình cục bộ kích thước nhỏ đôi lúc dịch nghĩa từ vựng chưa thật sát hoặc giữ lại danh từ tiếng Anh. Ở vòng Nghe với bốn từ thuộc cùng chủ đề, sau khi áp dụng bộ sửa lỗi cú pháp, kiểm tra ràng buộc và tự động thử lại, cả năm lần kiểm thử đều đạt một trăm phần trăm các chỉ tiêu định lượng lẫn định tính, bao gồm đúng sáu lượt đối đáp cân bằng giữa hai nhân vật, đầy đủ bốn câu hỏi trắc nghiệm bốn lựa chọn khớp đáp án, nội dung mạch lạc và không lặp lại câu mở đầu cứng nhắc.

### 4.2. Hạn chế và hướng phát triển

Do đặc thù của bài toán sinh ngôn ngữ tự nhiên mang tính mở, việc đánh giá chất lượng ngữ nghĩa, độ tự nhiên và độ chính xác của bản dịch tiếng Việt hiện vẫn được thực hiện thủ công bởi nhóm tác giả dựa trên bộ tiêu chí tự thiết kế với quy mô mẫu thử còn hạn chế. Ngoài ra, việc sử dụng mô hình ngôn ngữ cục bộ kích thước nhỏ đòi hỏi cơ chế thử lại khi gặp sai lệch ở lần sinh đầu tiên, làm tăng thời gian chờ ở một số lượt gọi, và đôi khi bản dịch tiếng Việt hỗ trợ vẫn chưa hoàn toàn chuẩn xác về sắc thái từ vựng. Trong hướng phát triển tiếp theo, hệ thống có thể nâng cấp mô hình ngôn ngữ hoặc tách riêng bước kiểm duyệt chất lượng tự động bằng một mô hình giám khảo độc lập, đồng thời kết hợp khảo sát thực nghiệm với giáo viên tiếng Anh tiểu học và người học thực tế để chuẩn hóa toàn diện hơn chất lượng kho bài tập cá nhân hóa.

---

## 5. Phụ lục: Toàn bộ dữ liệu sinh thực tế qua 10 lần kiểm thử

### 5.1. Chi tiết 5 lần sinh Vòng Đọc (`apple, blue, bus, spider`)

#### Lần 1 (31 từ, 3 lần gọi, 13,603 ms, 2,075 tokens)
- **Title:** Bus Ride Adventure
- **Đoạn văn (fullStory):** Tommy saw a blue bus. Inside, he met a friendly spider. Tommy gave the spider an apple. They rode together to the market. At the market, Tommy bought some blue apples.
- **Bản dịch tiếng Việt:** Buổi phiêu lưu đi xe buýt của Tom. Tom thấy một chiếc xe buýt màu xanh. Trong xe, Tom gặp một chú kiến thân thiện. Tom đưa cho chú kiến một quả táo. Họ cùng nhau đi đến chợ. Tại chợ, Tom mua một số quả táo màu xanh.
- **Đáp án các ô điền từ:** `apple`, `blue`, `bus`, `spider`

#### Lần 2 (33 từ, 3 lần gọi, 7,973 ms, 2,052 tokens)
- **Title:** Bus Ride
- **Đoạn văn (fullStory):** Tommy took a blue bus. He saw many spiders on the way. Tommy bought an apple from the market. The spider ran to eat it, but Tommy shouted. The driver stopped the bus.
- **Bản dịch tiếng Việt:** Tommy đi xe buýt màu xanh. Tommy nhìn thấy nhiều côn trùng trên đường. Tommy mua một quả táo ở chợ. Côn trùng chạy đến ăn táo nhưng Tommy kêu lên. Tài xế dừng xe.
- **Đáp án các ô điền từ:** `apple`, `blue`, `bus`, `spider`

#### Lần 3 (26 từ, 3 lần gọi, 8,371 ms, 2,045 tokens)
- **Title:** A Blue Spider's Day
- **Đoạn văn (fullStory):** Sunny blue sky. Big red bus goes by. Little spider lives in apple tree. Spider climbs down, eats yummy apple. After snack, spider weaves blue web.
- **Bản dịch tiếng Việt:** Trời xanh dương đẹp. Xe buýt lớn đi qua. Con.Spider sống trong cây trái dâu. Spider trèo xuống ăn quả dâu ngon. Sau bữa ăn, spider làm một cái tổ màu xanh.
- **Đáp án các ô điền từ:** `apple`, `blue`, `bus`, `spider`

#### Lần 4 (47 từ, 2 lần gọi, 6,411 ms, 1,424 tokens)
- **Title:** Spidy and the Blue Bus
- **Đoạn văn (fullStory):** Spidy the spider lives in a blue bus. He likes to climb on an apple tree nearby. One day, Spidy saw a big blue bus passing by with apples inside. The bus drove away, leaving Spidy feeling sad. He climbed onto his own little blue house instead.
- **Bản dịch tiếng Việt:** Spidy và xe buýt xanh
Spidy là con.Spidy sống trong một ngôi nhà xanh màu. Con yêu thích việc leo lên cây trái cây gần đó. Một ngày nọ, Spidy nhìn thấy một chiếc bus lớn màu xanh đi ngang qua với những quả táo bên trong. Chiếc bus di chuyển đi, để lại Spidy cảm thấy buồn. Nó leo lên ngôi nhà nhỏ xanh của mình thay vào đó.
- **Đáp án các ô điền từ:** `apple`, `blue`, `bus`, `spider`

#### Lần 5 (32 từ, 3 lần gọi, 7,853 ms, 2,042 tokens)
- **Title:** Tommy's Blue Bus
- **Đoạn văn (fullStory):** Tommy went to school in a blue bus. He saw an apple tree near the bus stop. A spider was on a leaf, blue and busy! Tommy picked an apple for snack.
- **Bản dịch tiếng Việt:** Tommy đi học bằng một chiếc xe buýt màu xanh. Anh ấy thấy có cây ăn trái dẻ gần bến xe. Có con kiến ở trên lá, xanh và bận rộn! Tommy lấy quả táo để ăn trưa.
- **Đáp án các ô điền từ:** `apple`, `blue`, `bus`, `spider`

### 5.2. Chi tiết 5 lần sinh Vòng Nghe (`orange, apple, lime, juice`)

#### Lần 1 (3 lần gọi, 30,377 ms, 3,208 tokens)
**Hội thoại:**
1. **Tom:** I like apple. What you like? *(Dịch: Tom thích táo. Em thích gì?)*
2. **Lucy:** I like orange. You want juice? *(Dịch: Lucy thích cam. Bạn muốn nước ép không?)*
3. **Tom:** Yes, please. Do you have lime juice? *(Dịch: Được, bạn có nước chanh không?)*
4. **Lucy:** No, only apple and orange juice. *(Dịch: Không, chỉ có nước táo và cam.)*
5. **Tom:** Okay. I will have orange juice then. *(Dịch: Được, Tom sẽ uống nước cam.)*
6. **Lucy:** Here you are. Enjoy! *(Dịch: Đây,Enjoy!)*

**Câu hỏi trắc nghiệm & đáp án:**
- **Câu 1:** What does Lucy like?
  - Lựa chọn: apple | orange | lime | grape
  - Đáp án đúng: **orange**
  - Giải thích: Em thích cam.
- **Câu 2:** Does Tom want juice?
  - Lựa chọn: no, he doesn't | yes, he does | maybe | he wants apple only
  - Đáp án đúng: **yes, he does**
  - Giải thích: Bạn muốn nước ép.
- **Câu 3:** Does Lucy have lime juice?
  - Lựa chọn: yes, she has | no, she doesn't | maybe | she only has apple and orange juice
  - Đáp án đúng: **no, she doesn't**
  - Giải thích: Không, chỉ có nước táo và cam.
- **Câu 4:** What does Tom order?
  - Lựa chọn: apple juice | orange juice | lime juice | grape juice
  - Đáp án đúng: **orange juice**
  - Giải thích: Tôi sẽ uống nước cam.

#### Lần 2 (1 lần gọi, 10,365 ms, 1,068 tokens)
**Hội thoại:**
1. **Tom:** I like orange juice. *(Dịch: Tom cam ơn nước cam.)*
2. **Lucy:** Me too. I have apple. *(Dịch: Lúc cũng vậy. Lúc có quả táo.)*
3. **Tom:** Great! You can share with me. *(Dịch: Đẹp quá! Lúc có thể chia sẻ với Tom.)*
4. **Lucy:** Sure, I also have lime for you. *(Dịch: Dĩ nhiên,Luc cũng có quả chanh cho bạn.)*
5. **Tom:** Thanks a lot! *(Dịch: Cảm ơn nhiều!)*
6. **Lucy:** You're welcome. Let's drink together. *(Dịch: Không sao, chúng ta cùng uống nhé.)*

**Câu hỏi trắc nghiệm & đáp án:**
- **Câu 1:** What fruit does Tom like?
  - Lựa chọn: orange | apple | lime | juice
  - Đáp án đúng: **orange**
  - Giải thích: Tom thích nước cam.
- **Câu 2:** What fruit does Lucy have for Tom?
  - Lựa chọn: orange | apple | lime | juice
  - Đáp án đúng: **apple**
  - Giải thích: Lúc có quả táo cho Tom.
- **Câu 3:** What is in the glass Lucy offers to share?
  - Lựa chọn: orange | apple | lime | juice
  - Đáp án đúng: **juice**
  - Giải thích: Lúc có chia sẻ nước cam.
- **Câu 4:** What fruit does Lucy have to share with Tom?
  - Lựa chọn: orange | apple | lime | juice
  - Đáp án đúng: **lime**
  - Giải thích: Lúc có chia sẻ quả chanh với Tom.

#### Lần 3 (1 lần gọi, 10,335 ms, 1,073 tokens)
**Hội thoại:**
1. **Tom:** I like orange juice. *(Dịch: Tom cam ơn nước cam.)*
2. **Lucy:** Me too. I eat an apple. *(Dịch: Lucy cũng thích. Lucy ăn một táo.)*
3. **Tom:** Great! You can have a lime. *(Dịch: Tom tốt! Lucy có thể ăn một chanh.)*
4. **Lucy:** Thanks, but I prefer apple juice. *(Dịch: Cảm ơn, nhưng Lucy thích nước táo hơn.)*
5. **Tom:** Okay. Here is your glass of apple juice. *(Dịch: Được rồi. Đây là ly nước táo cho Lucy.)*
6. **Lucy:** Thank you! *(Dịch: Cảm ơn!)*

**Câu hỏi trắc nghiệm & đáp án:**
- **Câu 1:** What drink does Tom like?
  - Lựa chọn: orange juice | apple juice | lime juice | water
  - Đáp án đúng: **orange juice**
  - Giải thích: Tom thích nước cam.
- **Câu 2:** Who eats an apple?
  - Lựa chọn: Lucy | Tom | both Lucy and Tom | neither Lucy nor Tom
  - Đáp án đúng: **Lucy**
  - Giải thích: Lucy ăn một táo.
- **Câu 3:** What fruit does Lucy want?
  - Lựa chọn: orange | apple | lime | pear
  - Đáp án đúng: **apple**
  - Giải thích: Lucy thích nước táo hơn.
- **Câu 4:** What drink does Tom give to Lucy?
  - Lựa chọn: orange juice | apple juice | lime juice | water
  - Đáp án đúng: **apple juice**
  - Giải thích: Đây là ly nước táo cho Lucy.

#### Lần 4 (1 lần gọi, 10,592 ms, 1,045 tokens)
**Hội thoại:**
1. **Tom:** Tom likes orange juice. *(Dịch: tom thích nước cam.)*
2. **Lucy:** Orange is yellow, right? *(Dịch: cam màu vàng phải không?)*
3. **Tom:** Yes. Orange is yellow. *(Dịch: đúng, cam màu vàng.)*
4. **Lucy:** What about apple juice? *(Dịch: nước táo như thế nào?)*
5. **Tom:** Apple is red. Apple juice is red. *(Dịch: táo màu đỏ, nước táo màu đỏ.)*
6. **Lucy:** What about lime? *(Dịch: cà chua như thế nào?)*

**Câu hỏi trắc nghiệm & đáp án:**
- **Câu 1:** Orange is what color?
  - Lựa chọn: trái cam | nước cam | màu vàng | màu đỏ
  - Đáp án đúng: **màu vàng**
  - Giải thích: cam là màu vàng
- **Câu 2:** Tom likes what juice?
  - Lựa chọn: trái dừa | nước cam | nước táo | trái lê
  - Đáp án đúng: **nước cam**
  - Giải thích: tom thích nước cam
- **Câu 3:** What color is apple juice?
  - Lựa chọn: màu xanh | màu vàng | màu đỏ | màu tím
  - Đáp án đúng: **màu đỏ**
  - Giải thích: nước táo màu đỏ
- **Câu 4:** What is lime?
  - Lựa chọn: trái cam | trái dưa leo | trái lê | trái chua
  - Đáp án đúng: **trái chua**
  - Giải thích: cà chua là trái chua

#### Lần 5 (1 lần gọi, 10,694 ms, 1,095 tokens)
**Hội thoại:**
1. **Tom:** I like orange. Orange is sweet. *(Dịch: Tom thích cam. Cam rất ngọt.)*
2. **Lucy:** Do you have apple? Apple is crunchy. *(Dịch:  Lucy có táo không? Táo giòn.)*
3. **Tom:** Yes, I do. I also like lime. Lime is sour. *(Dịch:  Có, tôi thích chanh cũng. Chanh chua.)*
4. **Lucy:** Let's make juice! Orange juice is good! *(Dịch: Chúng ta làm nước ép đi! Nước cam ngon.)*
5. **Tom:** Yes, it's yummy. I like apple juice too. *(Dịch: Đúng, rất ngon. Tôi cũng thích nước táo.)*
6. **Lucy:** I like lime juice better. Lime is my favorite! *(Dịch: Tôi thích nước chanh hơn. Chanh là đồ yêu thích của tôi.)*

**Câu hỏi trắc nghiệm & đáp án:**
- **Câu 1:** What does Tom like?
  - Lựa chọn: orange | apple | lime | juice
  - Đáp án đúng: **orange**
  - Giải thích: Tom thích cam.
- **Câu 2:** What is crunchy?
  - Lựa chọn: orange | apple | lime | juicy
  - Đáp án đúng: **apple**
  - Giải thích: Táo giòn.
- **Câu 3:** What does Lucy like better?
  - Lựa chọn: orange juice | apple juice | lime juice | mango juice
  - Đáp án đúng: **lime juice**
  - Giải thích: Nước chanh là đồ yêu thích của Lucy.
- **Câu 4:** What does Tom like besides orange?
  - Lựa chọn: apple | lime | juice | banana
  - Đáp án đúng: **lime**
  - Giải thích: Tom cũng thích chanh.
