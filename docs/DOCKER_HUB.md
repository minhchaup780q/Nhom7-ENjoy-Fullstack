# ENjoy trên Docker Hub và VPS

Dùng một repository Docker Hub cho 12 image ứng dụng, ví dụ `myteam/enjoy`. MariaDB, Redis và RabbitMQ dùng image gốc. VPS cần Linux AMD64, Docker Engine và Docker Compose v2. Sau khi cài gói lần đầu, VPS có thể cập nhật bằng `docker compose pull` và `docker compose up` mà không cần mã nguồn.

## Cài một lần trên GitHub

1. Tạo repository `enjoy` trên Docker Hub. Ưu tiên chế độ private vì image chứa model YOLO, tài liệu và nội dung bài học. Tạo [access token Docker Hub](https://docs.docker.com/security/access-tokens/) có Read và Write cho CI, không cần Delete. Dùng token Read riêng cho VPS nếu repo private.
2. Mở [Actions secrets và variables của repo GitHub](https://github.com/minhchaup780q/Nhom7-ENjoy-Fullstack/settings/secrets/actions). Thêm các giá trị sau.

| Loại | Tên | Giá trị |
| --- | --- | --- |
| Variable | `DOCKERHUB_USERNAME` | Tài khoản dùng để đăng nhập Docker Hub |
| Secret | `DOCKERHUB_TOKEN` | Token cho phép push |
| Variable | `DOCKERHUB_REPOSITORY` | Tùy chọn, mặc định `<DOCKERHUB_USERNAME>/enjoy`. Điền dạng `myteam/enjoy` khi dùng tổ chức |
| Variable | `VITE_GOOGLE_CLIENT_ID` | Tùy chọn, OAuth Web client ID công khai được nhúng vào image khi build |

3. Push trực tiếp hoặc merge pull request vào `dev` và `main` đều kích hoạt test, build và kiểm tra toàn bộ stack trước khi publish. Workflow phải có mặt trên từng nhánh. Nên bảo vệ cả hai nhánh và tag phát hành. Pull request và push nhánh `feature/**` chỉ chạy kiểm tra. Chạy thủ công từ `dev` hoặc `main` sẽ publish nhánh đã chọn khi workflow có trên nhánh mặc định.
4. Trên [GitHub Actions](https://github.com/minhchaup780q/Nhom7-ENjoy-Fullstack/actions), mở lần chạy thành công của đúng nhánh, tải artifact `enjoy-vps-<nhánh>-sha-<commit>`, giải nén lấy `enjoy-vps.tar.gz`. Chỉ lấy gói sau khi bước publish thành công. Nếu thiếu biến đăng nhập Docker Hub, bổ sung cấu hình rồi chọn **Re-run failed jobs** trên lần chạy mới nhất.

| Nguồn | Ví dụ tag web trên Docker Hub | Gói VPS mặc định |
| --- | --- | --- |
| `dev` | `web-dev`, `web-dev-sha-<commit>` | Theo bản dev mới nhất, project `enjoy-dev` |
| `main` | `web-main`, `web-main-sha-<commit>` | Theo bản main mới nhất, project `enjoy-aws` |
| Tag `v1.0.0` | `web-v1.0.0` | Cố định phiên bản, không cập nhật tag dev hoặc main |

Mỗi lần phát hành theo nhánh, workflow đẩy đủ 12 tag theo commit trước khi cập nhật 12 tag theo nhánh. Đợi workflow hoàn tất để tránh pull lẫn phiên bản trong lúc publish. Hai gói mặc định dùng volume riêng. Nếu chạy cả hai trên một VPS, dùng hai thư mục và đặt cổng, domain, mật khẩu riêng cho từng môi trường.

Không đưa `.env`, mật khẩu DB, SMTP, khóa Gemini, JWT, AWS key vào Git hoặc các biến build. CI sinh thông tin thử riêng cho mỗi lần chạy. OAuth client ID là thông tin công khai. Đổi ID khi build lại image web.

## Cài trên VPS

Chép `enjoy-vps.tar.gz` vào cùng thư mục triển khai qua SSH, ví dụ `/opt/enjoy`. Chạy các lệnh trong thư mục đó.

```sh
tar -xzf enjoy-vps.tar.gz
# Đăng nhập bằng token chỉ đọc nếu repository private
docker login
# Chỉ chạy khi chưa có .env
docker run --rm -v "$PWD:/work" -w /work --user "$(id -u):$(id -g)" node:22-bookworm-slim node docker/init-env.mjs
chmod 600 .env
```

Sửa `.env` riêng trên VPS. Database mới có dữ liệu bài học từ Flyway. Tài khoản và tiến độ trên máy cá nhân không tự chuyển sang VPS.

- Giữ `BIND_IP=127.0.0.1` nếu proxy HTTPS nằm cùng máy. Trỏ hai domain web và admin tới cổng 18080 và 18081 tương ứng, chuyển tiếp cả WebSocket. Sửa `WEB_ORIGIN`, `ADMIN_ORIGIN` thành hai URL HTTPS chính xác, không có dấu / cuối. Hạn chế quyền vào trang admin.
- Nhập `MAIL_USERNAME`, `MAIL_PASSWORD` để gửi OTP. Xác nhận bucket, vùng S3 và IAM role hoặc cung cấp thông tin xác thực AWS riêng trên VPS. Đăng ký domain trong Google OAuth.
- Giữ `GEMINI_API_KEY` trống ở môi trường dành cho trẻ em. Gateway hiện cho phép truy cập công khai API chatbot. Chỉ thử Gemini trong môi trường nội bộ dành cho người lớn, dùng dữ liệu giả theo [điều khoản Gemini API](https://ai.google.dev/gemini-api/terms).
- Máy chủ cần truy cập Internet để tải image và model Whisper khi chấm phát âm lần đầu. Kiểm tra giới hạn tài nguyên và dung lượng ổ đĩa trước khi chạy.

```sh
docker run --rm -v "$PWD:/work:ro" -w /work node:22-bookworm-slim node docker/check-env.mjs
docker compose config --quiet
docker compose pull
docker compose up -d --no-build --wait --wait-timeout 300
docker compose ps
docker run --rm --network host -v "$PWD:/work:ro" -w /work -e CHECK_CHATBOT=1 node:22-bookworm-slim node --env-file=.env docker/smoke.mjs
```

Nếu đặt BIND_IP bằng IP riêng thay vì localhost, truyền hai URL tương ứng sau tên file smoke.mjs. Kiểm tra thêm đăng nhập, OTP, S3 và quyền quản trị bằng cấu hình thật của VPS.

## Nâng cấp và phục hồi

Sao lưu dữ liệu, `.env` và gói phiên bản trước. Để cập nhật image sau khi Actions thành công, chạy từ thư mục đã giải nén của đúng nhánh.

```sh
docker compose pull && docker compose up -d --no-build --wait --wait-timeout 300
docker compose ps
```

Khi thay đổi manifest Compose, biến môi trường, SQL khởi tạo hoặc script triển khai, tải gói mới và giải nén vào đúng thư mục. Gói không ghi đè `.env`. Đối chiếu với `.env.example` trước khi cập nhật. Không cần thiết lập SSH cho GitHub Actions.

Để cố định hoặc quay lại một bản đã publish, thêm `ENJOY_VERSION=dev-sha-<commit>` hoặc `ENJOY_VERSION=main-sha-<commit>` vào `.env` trên VPS. Dùng mã commit đủ 40 ký tự từ phần Summary của lần chạy tương ứng. Chạy lại pull và up. Xóa dòng này để theo bản mới nhất của nhánh. Tùy chọn này áp dụng cho gói theo nhánh.

Nếu cấu hình triển khai cũng thay đổi, khôi phục gói cũ tương ứng. Kiểm tra tương thích schema trước khi hạ phiên bản. Không dùng `down -v` khi cần giữ dữ liệu. Thay mật khẩu trong file không tự đổi mật khẩu trong volume MariaDB và RabbitMQ đã tồn tại.
