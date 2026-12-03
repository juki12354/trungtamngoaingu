# Chatbot Gemini cho Vinh Languages

Chatbot tư vấn khóa học, cấp độ, học phí, giáo viên, cơ sở và cách đăng ký. Giao diện nằm ở góc dưới bên phải, dùng được với khách chưa đăng nhập. Ẩn ở `/kiem-tra`, `/ung-tuyen`, `/admin` để giữ luồng kiểm tra và quản trị tập trung.

**Trạng thái ngày 03/12/2026:** đã cấu hình `GEMINI_API_KEY` và `GEMINI_MODEL` trong Environment của Render. Website công khai trả `enabled: true`; thử `POST /api/chat` không cookie đăng nhập thành công HTTP 200, khoảng 2 giây. Đã mở giao diện chat và nhận câu trả lời tiếng Hàn; câu hỏi học phí tiếng Nhật trả đúng 12 tuần, 24 buổi và 3.000.000 VND theo dữ liệu công khai hiện tại. Khóa không nằm trong repository.

## Chạy local

1. Tạo API key ở [Google AI Studio](https://aistudio.google.com/apikey).
2. Nếu chưa có `.env`, sao chép `.env.example` thành `.env`. Điền:

   ```dotenv
   GEMINI_API_KEY=your_private_key_here
   GEMINI_MODEL=gemini-3.5-flash-lite
   ```

3. Chạy `npm.cmd run dev`, vào `http://127.0.0.1:5173`, bấm **Hỏi trợ lý Vinh**. Với bản production local, chạy `npm.cmd run build` rồi `npm.cmd start`, mở `http://127.0.0.1:3001`.
4. Thử “Tôi mới học tiếng Hàn, nên chọn khóa nào?”, rồi hỏi tiếp “Có lớp buổi tối không?”. Đối chiếu học phí/lịch với các trang công khai. Khởi động lại backend sau khi đổi biến môi trường.

`.env` đã được Git bỏ qua. Khóa không được viết trong React, không dùng `VITE_GEMINI_API_KEY`, không nhập vào ô chat. API key chỉ gửi từ backend tới Google qua header `x-goog-api-key`.

## Render

Trong dịch vụ `vinh-english-center`, vào **Environment** và thêm `GEMINI_API_KEY` cùng `GEMINI_MODEL`. Lưu rồi triển khai lại sau khi mã nguồn chatbot đã có trên nhánh được Render theo dõi. `render.yaml` đã khai báo hai biến; với dịch vụ hiện có vẫn cần kiểm tra Environment thực tế. Không đưa API key vào GitHub hoặc URL.

Model mặc định `gemini-3.5-flash-lite` có free tier theo [bảng giá Gemini](https://ai.google.dev/gemini-api/docs/pricing). Hạn mức/phạm vi truy cập phụ thuộc dự án Google, khu vực và có thể thay đổi. Để dùng miễn phí, chọn dự án free tier và kiểm tra quota ở AI Studio; ứng dụng không tự bật billing hoặc đổi sang model trả phí. Nếu nhận 429, chờ theo thông báo; không tự động thử liên tục. Có thể đổi `GEMINI_MODEL` sang model văn bản tương thích `generateContent` mà tài khoản được dùng, rồi khởi động lại.

## Dữ liệu và giới hạn

- Mỗi câu hỏi đọc snapshot mới của các cột công khai trong `courses`, `classes`, `teachers`, cùng cơ sở/ngôn ngữ/cấp độ dùng chung. Số chỗ được tính từ đăng ký đã xác nhận. Không gửi tên/email học viên, sessions, hồ sơ CV, tài liệu khóa học, ghi chú nội bộ hay ngân hàng đề/đáp án.
- Chọn tối đa 40 khóa theo từ khóa/ngôn ngữ trong hội thoại, 32 lớp còn tuyển sinh/đang học và 30 hồ sơ giáo viên. Đây là danh sách tham khảo có giới hạn; bot hướng dẫn vào trang lịch để xem đầy đủ, không hứa có lớp nếu thiếu dữ liệu. Lớp đăng ký được phải còn tuyển sinh và còn chỗ. Ngày và trạng thái được tính lại theo giờ Việt Nam.
- Nội dung người dùng nhập và lịch sử đang gửi được chuyển tới Google Gemini để tạo câu trả lời. Không lưu chat vào database, localStorage hoặc sessionStorage. Đóng khung vẫn giữ hội thoại trong bộ nhớ trang; bắt đầu lại/tải lại trang sẽ xóa. UI giữ tối đa 100 tin thành công, gửi tối đa 12 tin gần nhất với giới hạn dung lượng.
- Trợ lý chỉ tư vấn, không thực hiện đăng ký, thay đổi dữ liệu, duyệt CV hay xem tài khoản. Câu trả lời AI có thể sai; người học cần đối chiếu trang khóa học/lịch hoặc liên hệ trung tâm trước khi quyết định.
- Mỗi IP tối đa 12 câu/phút; toàn tiến trình tối đa 60 câu/phút. Bộ đếm trong bộ nhớ, đặt lại khi khởi động; không phải hạn mức chi phí và không thay thế quota Google. Backend chờ Gemini tối đa 30 giây; UI chờ tối đa 35 giây; reset hoặc rời trang kiểm tra sẽ hủy request. Không tự động gọi lại Gemini.
- React hiển thị trả lời dạng văn bản escaped. Nội dung AI không trở thành HTML hoặc liên kết ngoài có thể thực thi. Các nút đi tới khóa học, lịch và bài xếp lớp là liên kết nội bộ cố định.

## Hợp đồng API

`GET /api/chat/status` trả `{ "enabled": true }` khi có khóa và tên model hợp lệ. Đây là kiểm tra cấu hình, không gọi Google hay xác nhận quota/quyền API.

`POST /api/chat` nhận:

```json
{
  "message": "Có khóa tiếng Nhật cho người mới không?",
  "history": [
    { "role": "user", "text": "Tôi muốn học tiếng Nhật" },
    { "role": "model", "text": "Bạn đã từng học chưa?" }
  ]
}
```

Trả `{ "reply": "..." }`. `message`: 1–2.000 ký tự; `history`: tối đa 12 tin theo cặp user/model, mỗi tin tối đa 6.000 ký tự, tổng lịch sử tối đa 24.000 ký tự. Không nhận system role hay cấu hình/khóa do trình duyệt gửi. Lịch sử là dữ liệu do client gửi, không dùng để xác minh thông tin hoặc quyền truy cập.

Lỗi theo định dạng chung `{ "error": { "message": "..." } }`: 400 dữ liệu không hợp lệ, 403 sai origin, 422 nội dung bị chặn, 429 quá nhiều lượt (kèm `Retry-After`), 502 phản hồi hỏng/không đầy đủ, 503 chưa cấu hình/khóa hoặc model không dùng được, 504 quá thời gian. Không trả lỗi thô/khóa từ Google. API sử dụng REST [`generateContent`](https://ai.google.dev/api/generate-content) và không cần SDK mới.

## Kiểm tra

```powershell
node --test tests/chat.test.js
npm.cmd run lint
npm.cmd run build
npx.cmd playwright test tests/browser/chat.spec.js
```

API tests dùng database tạm và Gemini giả lập: kiểm tra dữ liệu riêng tư không gửi đi, thông tin công khai mới, lịch sử, key chỉ ở header backend, validation, timeout, hạn mức và lỗi upstream. Browser tests giả lập API chat để kiểm tra gửi nhiều lượt, retry/reset, bàn phím, điện thoại, văn bản escaped và trạng thái thiếu cấu hình. Các kiểm thử này không chứng minh API key thật hoặc bản Render đã hoạt động; cần chạy câu hỏi thật sau khi cấu hình key và triển khai.
