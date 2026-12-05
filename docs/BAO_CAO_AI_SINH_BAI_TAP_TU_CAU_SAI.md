# Báo cáo: Cơ chế sinh bài tập cá nhân hóa từ lỗi sai bằng LLM & RAG Qdrant và Đánh giá chất lượng

## 1. Luồng chuyển hóa từ câu hỏi sai thành bài tập cá nhân hóa và vai trò của RAG/Qdrant

Sau khi người học hoàn thành bài thi thử, hệ thống không cho làm lại nguyên văn các câu hỏi cũ mà thực hiện trích xuất các từ vựng làm sai gắn với chủ đề tương ứng để lưu vết tiến trình cải thiện riêng cho từng kỹ năng. Từ danh sách từ vựng cần ôn này, chức năng luyện tập cá nhân hóa triển khai hai luồng sinh bài tập tách biệt cho vòng Đọc và vòng Nghe, bảo đảm kết quả hoàn thành ở vòng này không làm giảm chéo số từ của vòng còn lại.

Ở vòng Đọc điền từ theo ngữ cảnh, hệ thống lọc các từ chưa hoàn thành riêng của kỹ năng đọc, loại bỏ từ trùng lặp và chọn ngẫu nhiên một từ đại diện cho mỗi chủ đề rồi chia thành từng trang nhỏ để người học dễ tiếp thu, đồng thời ưu tiên lấy hình ảnh minh họa chuẩn từ kho từ vựng của khóa học. Trước khi sinh đoạn văn, hệ thống cũng truy xuất ngẫu nhiên các cấu trúc ngữ pháp Pre-A1 rút gọn từ cơ sở dữ liệu vector Qdrant theo danh sách từ vựng và chủ đề để định hướng mẫu câu chuẩn sơ cấp. Các từ mục tiêu cùng ngữ cảnh ngữ pháp này được đưa vào mô hình ngôn ngữ lớn với các ràng buộc về độ dài đoạn văn trong khoảng bốn mươi đến năm mươi từ (chấp nhận đạt chuẩn từ ba mươi từ trở lên), sử dụng hoàn toàn tiếng Anh, chứa đầy đủ các từ cần ôn và kèm bản dịch tiếng Việt mặc định ẩn để người học chỉ mở xem khi cần hỗ trợ. Khi nhận kết quả từ mô hình, hệ thống đối chiếu cả dạng số và dạng chữ của từ vựng để tạo các ô trống điền từ chính xác mà không chèn thêm câu phụ giả.

Ở vòng Nghe hội thoại tương tác, hệ thống kết hợp kiến trúc truy xuất tăng cường (RAG) thông qua cơ sở dữ liệu vector Qdrant nhằm nâng cao tính tự nhiên và đa dạng của ngữ pháp. Kho dữ liệu gồm hai mươi hai cấu trúc ngữ pháp chuẩn trình độ sơ cấp được chuyển đổi trước thành vector ngữ nghĩa và lưu trữ trong Qdrant. Trước khi sinh hội thoại, hệ thống mã hóa chủ đề và danh sách từ vựng cần ôn thành vector truy vấn để tìm kiếm các cấu trúc ngữ pháp phù hợp nhất từ Qdrant, sau đó chọn ngẫu nhiên một số cấu trúc và rút gọn chỉ giữ lại tên cấu trúc cùng ví dụ tiếng Anh ngắn gọn nhằm tiết kiệm token và tránh lẫn tiếng Việt vào nội dung sinh. Nhờ ngữ cảnh ngữ pháp do RAG cung cấp, mô hình ngôn ngữ lớn tạo được đoạn đối thoại sáu lượt liền mạch giữa hai nhân vật Tom và Lucy trong cùng một bối cảnh thống nhất với các câu hoàn chỉnh có đầy đủ chủ ngữ, vị ngữ, đi kèm bộ câu hỏi trắc nghiệm bốn lựa chọn cho từng từ mục tiêu và phần giải thích ngắn gọn. Sau đó, hệ thống chuẩn hóa các phương án trả lời, xáo trộn ngẫu nhiên vị trí đáp án đúng và kết hợp bộ tổng hợp giọng đọc nhân tạo Edge-TTS để phát âm thanh hội thoại cho người học.

Để tối ưu chi phí vận hành, toàn bộ bài đọc và bài nghe sau khi sinh thành công đều được lưu trữ lại trong cơ sở dữ liệu theo từng người học, từng vòng và bộ từ vựng tương ứng. Khi người học thoát giữa chừng và quay lại, hệ thống ưu tiên khôi phục bài tập cũ mà không cần gọi lại mô hình ngôn ngữ lớn, chỉ sinh nội dung mới khi người học chủ động chọn đổi câu khác.

---

## 2. Cơ chế kiểm soát và chứng minh chất lượng bài tập sinh bởi LLM

Bên cạnh việc thiết kế câu lệnh gợi ý có cấu trúc, hệ thống đảm bảo và chứng minh chất lượng bài tập do mô hình ngôn ngữ lớn tạo ra thông qua hai lớp kiểm chứng: **hậu kiểm cấu trúc tự động** và **thực nghiệm đánh giá trên tập dữ liệu kiểm thử**.

Về mặt hậu kiểm tự động, đối với vòng Đọc, ứng dụng kiểm tra tính hợp lệ của dữ liệu, loại trừ ký tự ngoại ngữ lạ, kiểm soát độ dài đạt tối thiểu ba mươi từ và đối chiếu bắt buộc sự hiện diện của toàn bộ từ vựng mục tiêu nhằm bảo đảm số ô điền từ khớp chính xác với danh sách từ cần ôn. Đối với vòng Nghe, lớp hậu kiểm chuẩn hóa đoạn hội thoại về đúng sáu lượt đối đáp cân bằng gồm ba lượt của Tom và ba lượt của Lucy, đồng thời xác minh đủ số câu hỏi trắc nghiệm theo số từ mục tiêu, mỗi câu có đúng bốn phương án không trùng lặp và đáp án đúng luôn nằm trong tập lựa chọn. Nếu kết quả từ mô hình thiếu thành phần bắt buộc hoặc sai định dạng, hệ thống tự động thử lại có kiểm soát và thông báo cho người học thay vì hiển thị dữ liệu mẫu giả.

Về mặt thực nghiệm, nhóm tác giả tiến hành kiểm thử tổng cộng **bốn mươi lượt sinh độc lập** trên hai bộ từ vựng khác nhau (mỗi bộ thực hiện mười lần cho vòng Đọc và mười lần cho vòng Nghe), kết hợp thống kê định lượng và chấm điểm thủ công theo năm tiêu chí sư phạm gồm: đủ từ mục tiêu, cấu trúc câu có nghĩa và mạch lạc, khả năng suy luận chọn đáp án từ ngữ cảnh, độ phù hợp trình độ sơ cấp và tính đa dạng nội dung.

| Bộ dữ liệu kiểm thử | Vòng luyện tập | Số lượt thử | Đạt chuẩn cấu trúc & đủ từ | Đạt chuẩn ngữ nghĩa & đáp án phù hợp |
| :--- | :--- | :---: | :---: | :---: |
| **Bộ 1** (`apple, blue, bus, spider` / `orange, apple, lime, juice`) | Vòng Đọc | 10 | **10/10 (100%)** | **10/10 (100%)** |
| **Bộ 1** (`orange, apple, lime, juice` — *Food & drink*) | Vòng Nghe | 10 | **10/10 (100%)** | **10/10 (100%)** |
| **Bộ 2** (`doll, skirt, garden, green`) | Vòng Đọc | 10 | **10/10 (100%)** | **10/10 (100%)** |
| **Bộ 2** (`pink, yellow, purple, green` — *Colours*) | Vòng Nghe | 10 | **9/10 (90%)** | **9/10 (90%)** |

Kết quả thực nghiệm cho thấy độ ổn định cao của hệ thống: vòng Đọc đạt **20/20 (100%)** trên cả hai bộ từ vựng với độ dài tự nhiên từ 26 đến 41 từ, câu văn mạch lạc và ngữ cảnh đủ rõ để chọn đáp án; vòng Nghe đạt **19/20 (95%)** toàn diện cả sáu lượt đối đáp cân bằng và bốn câu hỏi trắc nghiệm chuẩn, trường hợp duy nhất AI trả dữ liệu sai định dạng ở Bộ 2 đã được lớp hậu kiểm phát hiện và chặn hiển thị dữ liệu giả.

---

## 3. Hạn chế và hướng phát triển

Do đặc thù của bài toán sinh ngôn ngữ tự nhiên mang tính mở, việc đánh giá chất lượng ngữ nghĩa, độ tự nhiên của hội thoại và mức độ phù hợp sư phạm hiện vẫn được thực hiện thủ công bởi nhóm tác giả dựa trên bộ tiêu chí tự thiết kế với quy mô bốn mươi mẫu thử. Ngoài ra, mô hình ngôn ngữ cục bộ kích thước nhỏ đôi khi vẫn phát sinh sai lệch định dạng ở tỷ lệ thấp hoặc dịch nghĩa tiếng Việt chưa thật sát sắc thái từ vựng. Trong hướng phát triển tiếp theo, hệ thống có thể bổ sung cơ chế chấm điểm ngữ nghĩa tự động bằng một mô hình giám khảo độc lập, kết hợp khảo sát thực nghiệm với giáo viên tiếng Anh tiểu học và người học thực tế trên nhiều chủ đề đa dạng hơn để nâng cao toàn diện độ tin cậy của kho bài tập cá nhân hóa.
