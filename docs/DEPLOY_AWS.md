# Triển khai ENjoy trên một máy EC2

Bộ này dùng Docker Compose trên **một máy Linux x86_64**, có thể đặt sau Application Load Balancer (ALB). Tất cả database và model nằm trên máy đó. Cấu hình chưa tạo sẵn tài nguyên AWS, ECS, RDS hay hệ thống dự phòng khi mất máy.

Dùng `compose.aws.yaml` từ thư mục gốc. File `docker-compose.yml` cũ vẫn dành cho Redis và RabbitMQ khi phát triển. Hai project dùng các volume khác nhau.

Nếu muốn chạy bằng `docker compose pull` trên VPS mà không build từ mã nguồn, dùng [quy trình phát hành qua Docker Hub](DOCKER_HUB.md).

## 1. Chuẩn bị

- Cài Docker Engine với BuildKit và Docker Compose v2 trở lên. Các lệnh tiện ích bên dưới dùng Node 22, có thể chạy trên máy phát triển.
- Khi thử nghiệm, đo RAM và CPU với `docker stats` trước khi chọn kích thước EC2. YOLO và Whisper vẫn chạy trên máy chủ.
- Cho máy tải các gói build và model từ Internet, gồm Docker Hub, Maven, npm, PyPI, PyTorch và Hugging Face. Edge TTS, Google, SMTP và S3 cần kết nối riêng khi sử dụng.
- Chuyển bản mã nguồn đã cập nhật lên máy. Cần cả `docker/`, `Backend/`, `Web/`, `infrastructure/`, `compose.aws.yaml` và `.env.example`. Đảm bảo có `Backend/object-detection-service/object/best.pt`. Tránh gửi thư mục .git, file cấu hình IDE, target, node_modules, data và file `.env.local.properties`.
- Tại máy mới, tạo `.env` một lần bằng `node docker/init-env.mjs`. Script tạo các mật khẩu ngẫu nhiên và khóa JWT riêng, từ chối ghi đè file cũ. Nếu đã có `.env` cho môi trường đích, chuyển file đó qua kênh riêng và bỏ qua bước tạo. Trên Linux chạy `chmod 600 .env`. Giữ bản sao an toàn cùng bản sao lưu database.
- Nếu EC2 chỉ cài Docker, có thể dùng `docker run --rm -v "$PWD:/work" -w /work --user "$(id -u):$(id -g)" node:22-bookworm-slim node docker/init-env.mjs` trong thư mục gốc thay cho lệnh Node trên.

## 2. Điền cấu hình trong .env

| Biến | Việc cần làm |
| --- | --- |
| `BIND_IP`, `WEB_PORT`, `ADMIN_PORT` | Mặc định chỉ lắng nghe trên 127.0.0.1, cổng 18080 và 18081. Với ALB, dùng IP riêng của EC2 hoặc 0.0.0.0 và giới hạn nguồn bằng security group. |
| `WEB_ORIGIN`, `ADMIN_ORIGIN` | Điền đúng hai origin, ví dụ `https://learn.example.com` và `https://admin.example.com`. Không thêm dấu / cuối hoặc đường dẫn. Dùng hai host riêng. |
| `MAIL_HOST`, `MAIL_PORT`, `MAIL_USERNAME`, `MAIL_PASSWORD` | Nhập tài khoản gửi OTP và thư mời. Cấu hình hiện có dùng SMTP STARTTLS cổng 587. Thay mật khẩu SMTP cũ từng lưu trong Git, dùng mật khẩu ứng dụng mới nếu dùng Gmail. |
| `VITE_GOOGLE_CLIENT_ID` | ID OAuth Web công khai. Để trống sẽ dùng ID cũ của ứng dụng. Thêm WEB_ORIGIN vào Authorized JavaScript origins và build lại web sau khi đổi ID. Tuyệt đối tránh đưa client secret vào Vite. |
| `S3_BUCKET`, `AWS_REGION` | Xác nhận bucket và vùng. Giá trị mẫu lấy từ learning-service. Đảm bảo quyền upload theo prefix và kiểm tra URL đọc mà ứng dụng trả về. Các URL có sẵn trong SQL vẫn trỏ tới tài nguyên cũ nếu chỉ đổi tên bucket. |
| `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_SESSION_TOKEN` | Ưu tiên để trống trên EC2 và cấp IAM role với quyền cần thiết cho S3. Nếu dùng thông tin xác thực tạm thời, cung cấp đủ ba biến và thay khi hết hạn. |
| `LEADERBOARD_TOURNAMENT_ID` | ID giải của tiến trình Socket.IO. Kiểm tra lại khi nhập database hay đổi giải tuần. Giá trị mặc định là 1. |
| `GEMINI_API_KEY`, `GEMINI_MODEL` | Dán key từ [Google AI Studio](https://aistudio.google.com/apikey) vào `.env` ở gốc repo. Mặc định dùng `gemini-3.5-flash-lite`. Chỉ chatbot-service nhận key. |
| `WHISPER_MODEL_SIZE`, `WHISPER_DEVICE`, `WHISPER_COMPUTE_TYPE` | Mặc định small.en trên CPU int8. Image hiện tại dành cho CPU. Model được tải trong lần chấm phát âm đầu tiên. |

Giữ nguyên chuỗi hex do script sinh cho mật khẩu RabbitMQ vì URL kết nối có chứa mật khẩu. Không công khai kết quả `docker compose config` đầy đủ hoặc log có chứa thông tin đăng nhập. Chỉ chuyển cho từng container những biến cần dùng. Tên DNS và cổng nội bộ được quy định trong Compose và mã ứng dụng.

### Thử Gemini nội bộ

Chỉ thử với người lớn và dữ liệu giả. Khi nhập key, chatbot sẽ gửi câu hỏi và ngữ cảnh tới Google. [Điều khoản Gemini API](https://ai.google.dev/gemini-api/terms) giới hạn việc tích hợp vào ứng dụng hướng tới hoặc có khả năng được người dưới 18 tuổi truy cập. ENjoy có chức năng dành cho trẻ em. Không bật Gemini trên môi trường đó. Các đường dẫn chatbot hiện được Gateway cho truy cập công khai, vì vậy chỉ dùng key trong môi trường test riêng tư.

- Chạy IDE từ thư mục gốc hoặc `Backend/chatbot-service` rồi khởi động lại chatbot sau khi đổi key. Với Compose đang chạy, dùng `docker compose -f compose.aws.yaml up -d --build chatbot-service`. Lệnh restart đơn thuần sẽ giữ lại biến môi trường cũ.
- Tra [hạn mức dự án](https://aistudio.google.com/rate-limit?timeRange=last-28-days) trước khi thử liên tục. Một thao tác có thể gọi nhiều API. Lỗi 429 báo chạm hạn mức, 503 kèm thông báo thiếu GEMINI_API_KEY nghĩa là container chưa có key.
- Không nhập key vào frontend hay gửi lên Git. Để trống key khi triển khai cho người dùng. Không dùng dữ liệu thật của học sinh để thử nghiệm.

## 3. Khởi động và kiểm tra

```sh
docker compose -f compose.aws.yaml config --quiet
docker compose -f compose.aws.yaml up -d --build
docker compose -f compose.aws.yaml ps -a
docker compose -f compose.aws.yaml logs --tail 40 learning-service chatbot-service
node --env-file=.env docker/smoke.mjs
```

Trên Linux, sau khi chatbot đăng ký với Eureka, chạy `CHECK_CHATBOT=1 node --env-file=.env docker/smoke.mjs` để kiểm tra thêm API ngữ pháp. Khi khởi tạo đúng, log chatbot hiển thị 22 tài liệu từ `grammar.text`. Việc nạp và tra ngữ pháp chạy cục bộ, không tốn yêu cầu Gemini. Cấu hình Ollama và Qdrant cũ được giữ dưới dạng comment trong Compose, .env.example, application.yml, pom.xml và AIConfig.java.

Script kiểm tra mặc định chạy trên máy có port lắng nghe ở localhost. Khi dùng IP riêng hoặc từ máy khác, truyền hai địa chỉ trực tiếp, ví dụ `node docker/smoke.mjs https://learn.example.com https://admin.example.com`. Kiểm tra thực tế thêm đăng nhập, OTP, quyền quản trị, upload, âm thanh, webcam và phản hồi chatbot trước khi mở cho người dùng.

- Mặc định truy cập http://localhost:18080 và http://localhost:18081. Hai Nginx phục vụ SPA, chuyển `/api/` tới Gateway và `/socket.io/` tới Socket.IO ngay trên cùng origin. API nội bộ có đoạn `/internal/` bị chặn tại Nginx.
- Lần đầu có thể mất nhiều phút. Gateway chờ Eureka tìm được learning-service qua API bài kiểm tra đầu vào. Chatbot không cần tải model Ollama.
- Dockerfile web chạy Vite để tạo bundle. Lệnh `npm run build` trong từng ứng dụng vẫn kiểm tra TypeScript, hiện có lỗi ngoài phần deploy. Build Maven trong Docker bỏ qua test. Các kiểm tra container không thay thế test nghiệp vụ.

## 4. Cấu hình AWS

1. Tạo hai target group HTTP, dùng cổng của web và admin tương ứng. Chọn đường dẫn health check `/healthz` để kiểm tra Nginx. Dùng `/api/placement-test/content` nếu muốn kiểm tra cả Gateway và learning-service.
2. Tạo [HTTPS listener trên ALB](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/load-balancer-listeners.html) với chứng chỉ ACM cho hai host, chuyển tiếp theo tên miền. Trỏ DNS tới ALB. Cho phép WebSocket và đặt thời gian chờ phù hợp với tác vụ AI dài. Dùng HTTPS cho camera và microphone.
3. Giới hạn inbound 18080 và 18081 của EC2 cho security group ALB. Giới hạn truy cập trang quản trị cho nhóm được phép. Không mở cổng database, Redis, RabbitMQ hay Eureka ra Internet. Rà quyền từng API, giới hạn tần suất các API AI công khai và kiểm tra xác thực Socket.IO trước khi mở công khai.
4. Gắn [IAM role cho EC2](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/iam-roles-for-amazon-ec2.html) nếu cần upload. Khi container không lấy được thông tin từ IMDSv2, kiểm tra [hop limit dành cho container](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instancedata-data-retrieval.html) và phạm vi quyền của role. Đây là role của máy, các container khác trên máy cũng có thể tiếp cận.

## 5. Dữ liệu và vận hành

- Volume database mới khởi tạo bốn schema MariaDB. Hibernate tạo bảng, learning-service chạy Flyway sau đó. Giữ tên `enjoy_learning_db` vì các migration dùng trực tiếp tên này. Không bật clean-on-start.
- Database mới có dữ liệu bài học từ migration. User, quyền admin, XP, tiến độ và thống kê trên máy cá nhân không tự chuyển qua. Nếu cần dữ liệu cũ, sao lưu cả bốn schema cùng bảng lịch sử Flyway và thử khôi phục vào môi trường riêng trước khi cho các service chạy. Không nhập chồng bản dump lên dữ liệu mẫu.
- Sao lưu database và volume quan trọng ra ngoài máy trước khi nâng cấp. Kiểm tra khôi phục định kỳ. Mật khẩu MariaDB và RabbitMQ chỉ khởi tạo cho volume mới. Khi cần đổi, đồng bộ mật khẩu trong dịch vụ đang lưu dữ liệu và trong .env.
- Sau khi cập nhật, chạy lại `docker compose -f compose.aws.yaml up -d --build`. Để dừng dùng `docker compose -f compose.aws.yaml down`. Tùy chọn `-v` sẽ xóa volume dữ liệu.
- Nếu chạy Java từ IDE, cung cấp `DB_PASSWORD`, `JWT_SIGNER_KEY`, `MAIL_USERNAME` và `MAIL_PASSWORD` qua môi trường hoặc file `.env.local.properties` tại gốc repo. Khóa JWT của auth-service và Gateway phải giống nhau. File này chỉ dùng cho môi trường phát triển. Thay các thông tin cũ đã xuất hiện trong lịch sử Git, kể cả khi đã xóa chúng khỏi source hiện tại.
