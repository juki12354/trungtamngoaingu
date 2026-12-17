# Vinh Language Center — Trung tâm 16 ngôn ngữ

## Website Visual Studio

**[Mở Vinh Languages trên Render](https://vinh-languages-mvc.onrender.com/)** · [Đăng ký tài khoản](https://vinh-languages-mvc.onrender.com/dang-ky-tai-khoan) · [Xem lớp học](https://vinh-languages-mvc.onrender.com/lich-khai-giang) · [Cổng quản trị](https://vinh-languages-mvc.onrender.com/dang-nhap?ReturnUrl=%2FAdmin)

Bản giao diện mới chạy ASP.NET Core MVC và PostgreSQL. Lần mở đầu sau khi máy chủ nghỉ có thể mất khoảng một phút. Người dùng mới tạo tài khoản riêng cho bản này. **QR payOS trên website là thanh toán thật.** Xem [mã nguồn và hướng dẫn Visual Studio](VisualStudio/README.md).

## Bản React

Đồ án chạy thực tế bằng **React + Vite**, giao diện tiếng Việt, có **Express API**, **SQLite khi chạy local** và **PostgreSQL khi dùng hosting**. Dữ liệu đăng ký, tài khoản, điểm và thay đổi của Admin được lưu trong database.

Bản cập nhật ngày 31/10/2026 hỗ trợ **Anh, Trung, Hàn, Nhật, Pháp, Đức, Ý, Tây Ban Nha, Bồ Đào Nha, Nga, Ả Rập, Hindi, Thái, Indonesia, Việt và Thổ Nhĩ Kỳ**. Có **99 khóa học, 24 giáo viên**, lộ trình theo HSK/TOPIK/JLPT/A1–C2 và **288 câu kiểm tra năng lực** theo từ vựng, ngữ pháp, đọc hiểu. Database local đủ ca tiếng Anh có **302 lớp**. Kết quả gợi ý đúng ngôn ngữ, cấp độ và lớp còn chỗ. Xem [cấp độ và cách xếp lớp](docs/COMPETENCY.md).

Chạy `npm.cmd run backup` rồi `npm.cmd run seed:languages` để nâng cấp database local; ứng dụng cũng tự nâng cấp khi khởi động. Bộ SQL Server trong [database/sqlserver](database/sqlserver/README.md) có script nâng cấp riêng cho database đã tạo.

Từ 10/12/2026, khóa đã có lịch tự bổ sung ba ca cho đợt tiếp theo khi hết lớp còn nhận đăng ký; tổng số lớp tăng theo các đợt khai giảng. Lịch và đăng ký cũ được giữ nguyên. Trang đăng ký hiển thị ngày khai giảng, chỗ còn trống và yêu cầu chọn lại nếu mở liên kết lớp đã đóng. Xem [cách duy trì lớp đang tuyển sinh](docs/CLASS-SCHEDULES.md).

## Thanh toán học phí

**[Mở trang thanh toán học phí](https://vinh-english-center.onrender.com/hoc-vien?tab=payments)**. Chọn **Thanh toán học phí** ở đầu trang và đăng nhập bằng tài khoản đã đăng ký lớp. Nếu lớp vừa được duyệt, chọn **Làm mới học phí**. Với khoản phải thu qua payOS, chọn **Xem và thanh toán → Thanh toán qua payOS**. Đăng nhập bằng tài khoản quản trị sẽ mở trang quản lý học phí.

**[Bấm thử thanh toán trên website](https://vinh-english-center.onrender.com/thu-thanh-toan)**. Không cần đăng nhập. Chọn vai Học viên để thử đóng tiền, chuyển sang Admin để đối chiếu chuyển khoản rồi trở lại Học viên để xem biên nhận. Mẫu này không thu tiền thật và không cấp quyền truy cập Admin của trung tâm.

Khi payOS được bật, mã QR hiện ngay sau khi đăng ký thành công lớp có học phí. Học viên có thể mở lại mã trong **Học viên → Học phí**. Khách có thể xem lại trên cùng trình duyệt trong một giờ. Trung tâm duyệt lớp riêng để mở lịch học và tài liệu. Admin vào **Học phí** để đối chiếu giao dịch và theo dõi số tiền đã thu.

Chạy `npm.cmd run demo:payments` để dùng hai lớp mẫu trên [bản thử riêng](http://127.0.0.1:3015/hoc-vien?tab=payments). Dữ liệu chỉ nằm trong bộ nhớ. Bản triển khai mặc định tắt thu tiền thật cho đến khi có cấu hình. Xem [hướng dẫn thử và kết nối thanh toán](docs/PAYMENTS.md).

## Quan hệ dữ liệu

Bản cập nhật 05/11/2026: nối đầy đủ 17 bảng qua 19 khóa ngoại; `news` có tác giả, `metadata` có người cập nhật và câu hỏi được nối với lượt kiểm tra. Xem [các quan hệ mới và cách cập nhật sơ đồ SSMS](docs/CONNECTED-TABLES.md). Database SQL Server đã có chạy script `11`; SQLite/PostgreSQL tự nâng cấp khi khởi động.

## Chatbot Gemini

Bấm **Hỏi trợ lý Vinh** ở góc dưới website để hỏi về khóa học của 16 ngôn ngữ, học phí, giáo viên, giờ học và cách đăng ký. Bot lấy dữ liệu công khai mới nhất từ database mỗi câu hỏi; không đọc tài khoản học viên, CV hoặc đáp án bài kiểm tra. Có câu hỏi gợi ý, lịch sử nhiều lượt trong bộ nhớ, gửi lại khi lỗi và bắt đầu cuộc trò chuyện mới. Khung chat ẩn ở trang kiểm tra, ứng tuyển và Admin.

Tạo khóa tại [Google AI Studio](https://aistudio.google.com/apikey), sao chép `.env.example` thành `.env` nếu chưa có, rồi điền `GEMINI_API_KEY` trong `.env`. Mặc định `GEMINI_MODEL=gemini-3.5-flash-lite`; khởi động lại `npm.cmd run dev` hoặc `npm.cmd start` sau khi đổi. Trên Render, thêm hai biến này trong **Environment**, rồi **Save, rebuild, and deploy**. Khóa chỉ ở backend, không dùng tiền tố `VITE_` và không đưa lên GitHub.

**Đã bật Gemini trên website Render ngày 03/12/2026.** Đã thử chat khi chưa đăng nhập qua cả API và giao diện; Gemini trả lời dựa trên khóa học trong PostgreSQL. Thiếu khóa hoặc hết hạn mức sẽ hiện thông báo và hướng dẫn tư vấn. Xem [cấu hình, hạn mức và API chatbot](docs/GEMINI-CHATBOT.md).

## Tuyển dụng giáo viên

Vào **Giáo viên → Ứng tuyển giáo viên** (`/ung-tuyen`), đăng nhập/tạo tài khoản và gửi CV PDF/DOCX tối đa 5 MB kèm ngôn ngữ/cấp độ, chứng chỉ và kinh nghiệm. QTV vào **Admin → Tuyển dụng giáo viên** để đọc CV, xác nhận cấp độ và giao đề tương ứng; có thể sửa hai nhiệm vụ tự luận theo CV. Ứng viên làm bài trong 60 phút, lưu nháp tự động và nộp trên cùng trang. QTV chấm tự luận, ghi phản hồi rồi duyệt/không duyệt. Hệ thống chặn duyệt khi chưa hoàn thành đề mới nhất và giữ CV, ghi chú nội bộ riêng tư.

Đây là sàng lọc nội bộ với QTV đối chiếu CV, không có AI tự đọc/xác thực chứng chỉ. Website dùng SQLite/PostgreSQL tự bổ sung bảng khi khởi động. SQL Server dùng [script nâng cấp 10](database/sqlserver/10-teacher-recruitment.sql). Chi tiết [quy trình và API](docs/teacher-recruitment.md). Mã tuyển dụng và chatbot đã có trên nhánh `main` và bản Render.

## Hosting miễn phí, không cần bật máy cá nhân

**[Mở website Vinh English Center](https://vinh-english-center.onrender.com)** — đã triển khai; chatbot Gemini được kiểm tra trực tiếp ngày 03/12/2026.

Website chạy trên **Render Free + Neon Free**, dùng được khi máy cá nhân đã tắt. Người xem vào **Đăng nhập → Đăng ký ngay** để tạo tài khoản học viên. Đã kiểm tra đăng ký lớp, Admin duyệt/nhập điểm, tải tài liệu và giữ dữ liệu sau khi khởi động lại máy chủ. Mật khẩu Admin được lưu riêng cho chủ dự án, không công khai trong repository.

Xem [hướng dẫn triển khai và quản lý hosting](docs/DEPLOY-RENDER.md).

Render Free ngủ khi không truy cập; lần mở lại có thể chờ khoảng một phút. Dữ liệu lưu riêng ở Neon vẫn còn khi server khởi động lại. Cả hai có hạn mức miễn phí; không chọn gói trả phí.

## Chạy trên Windows

Yêu cầu **Node.js 24 trở lên**. Mở PowerShell tại thư mục dự án:

```powershell
npm.cmd ci
npm.cmd run dev
```

Mở **http://127.0.0.1:5173**. API chạy ở cổng **3001**. Dừng bằng `Ctrl+C`.

Có thể nhấp đúp **CHAY-WEBSITE.cmd** để cài thư viện nếu cần rồi chạy website.

Để có đủ ca tiếng Anh trong database mới, chạy `npm.cmd run seed:classes`. Lệnh bổ sung 18 lớp tiếng Anh, chạy lại không tạo trùng. Các ngôn ngữ mới được thêm sẵn ca sáng, tối và cuối tuần. Xem [chi tiết ca tiếng Anh](docs/CLASS-SCHEDULES.md).

Bài kiểm tra mới có 15–21 câu tùy số nhóm cấp độ của ngôn ngữ, tổng 288 câu trong ngân hàng năng lực. Giữ 175 câu khảo sát cũ để tương thích lượt làm bài đã có; toàn ngân hàng có 463 câu. Có lộ trình tại `/lo-trinh`, tìm cơ sở tại `/co-so`, học thử tại `/hoc-thu` và tư vấn tại `/tu-van`. Với database tiếng Anh rất cũ, chạy `seed:teachers` và `seed:public` trước `seed:languages`.

Lịch khai giảng hỗ trợ lọc đồng thời khóa học, cơ sở, ngày bắt đầu, ca sáng/chiều/tối, học phí tối đa và chỗ trống. Bộ lọc lưu trên URL. Học thử/tư vấn lưu loại yêu cầu, độ tuổi, khóa quan tâm, cơ sở và mục tiêu; Admin xử lý trong mục **Tư vấn**. Gửi form chưa xác nhận lịch hẹn. Xem [phạm vi cập nhật](docs/PUBLIC-EXPERIENCE.md).

Database có 24 giáo viên mẫu kèm ngôn ngữ giảng dạy, bằng cấp, kinh nghiệm và thành tích. Admin → Giáo viên → Sửa có thể chọn nhiều ngôn ngữ; trường **Thành tích nổi bật** hiển thị mỗi dòng thành một mục trong hồ sơ công khai. Các hồ sơ và thành tích là dữ liệu minh họa của đồ án.

Để chạy bản đã build:

```powershell
npm.cmd run build
npm.cmd start
```

Mở **http://127.0.0.1:3001**. Lệnh này vẫn chạy ở chế độ demo local nếu không đặt `NODE_ENV=production`.

## Tài khoản dùng thử

Các tài khoản dưới đây chỉ dùng khi chạy chế độ demo trên máy. Link chia sẻ công khai sử dụng tài khoản Admin riêng.

| Vai trò  | Email                  | Mật khẩu         |
| -------- | ---------------------- | ---------------- |
| Admin    | `admin@vinhenglish.vn` | `Admin@123456`   |
| Học viên | `hocvien@example.com`  | `Student@123456` |

Tài khoản mẫu chỉ được tạo khi database chưa có người dùng, trong chế độ phát triển/demo. Mật khẩu trong database được băm bằng scrypt với salt riêng. Các thông tin đăng nhập trên chỉ phục vụ trình diễn đồ án.

## Chức năng

- **Khách:** trang chủ, giới thiệu, tìm/lọc 99 khóa theo ngôn ngữ và cấp độ, lộ trình theo mục tiêu, tìm cơ sở, học phí, hồ sơ giáo viên, lịch khai giảng, tin tức, tư vấn, học thử và đăng ký lớp.
- **Kiểm tra năng lực:** chọn ngôn ngữ, làm từ vựng/ngữ pháp/đọc hiểu theo nhóm cấp độ; giữ đề trong 30 phút, chấm tại server, phân tích kỹ năng và gợi ý lớp còn chỗ đúng cấp độ. Nộp lại không thêm kết quả. Đây là sàng lọc xếp lớp, không phải kỳ thi chứng chỉ.
- **Học viên:** tự tạo tài khoản, đăng nhập/đăng xuất, đổi mật khẩu và thu hồi mọi phiên cũ, xem lịch tuần, điểm, tải tài liệu PDF/DOCX và ghi chú `.txt`, sửa hồ sơ, xem lại bài kiểm tra.
- **Admin:** CRUD nội dung; duyệt/hủy đăng ký, tiếp nhận và xác minh tài khoản; nhập điểm; quản lý thứ/giờ/phòng/trạng thái lớp; tải tài liệu tối đa 5 MB; xử lý tư vấn theo trạng thái; báo cáo đăng ký theo tháng, sĩ số và xuất Excel 3 sheet.
- **Nghiệp vụ:** chống trùng theo email hoặc tài khoản trong cùng lớp; kiểm tra sức chứa và trạng thái tuyển sinh lúc đăng ký/duyệt; chống trùng lịch giáo viên và phòng cùng cơ sở; tải tài liệu theo quyền lớp; chặn xóa dữ liệu còn liên kết; phân quyền API.

Đăng ký khi chưa đăng nhập vẫn được lưu. Admin vào **Đăng ký & điểm → Tiếp nhận**, chọn tạo tài khoản mới hoặc liên kết tài khoản đã có, xác nhận đã liên hệ xác minh rồi lưu. Sau đó dùng **Sửa → Đã xác nhận** để duyệt lớp. Đăng ký khi đã đăng nhập tự gắn vào tài khoản hiện tại. Không tự gắn đăng ký khách chỉ dựa trên email.

## Kịch bản trình diễn

1. Mở **Khóa học**, tìm “IELTS”, xem thông tin và lịch lớp.
2. Làm **Kiểm tra trình độ**, trả lời đủ các câu và xem gợi ý.
3. Tạo tài khoản hoặc đăng nhập học viên, vào **Đăng ký khóa học**, chọn lớp và gửi thông tin.
4. Đăng nhập Admin, chọn **Đăng ký & điểm**, tìm học viên, sửa trạng thái thành **Đã xác nhận**, nhập điểm nếu cần.
5. Đăng nhập lại học viên để xem lịch học, kết quả và tải tài liệu.
6. Thử thêm/sửa/xóa một khóa học chưa được sử dụng; thử xóa khóa có lớp để xem kiểm tra ràng buộc.

## Cấu trúc

```text
src/
  App.jsx                  Router, phiên đăng nhập, header/footer
  lib.jsx                  API client và thành phần dùng chung
  pages/Home.jsx           Trang chủ
  pages/PublicPages.jsx    Khóa học, giáo viên, tin tức, liên hệ
  pages/Enrollment.jsx     Đăng ký khóa học
  pages/Placement.jsx      Bài test và xem lại đáp án
  pages/Login.jsx          Đăng nhập/đăng ký tài khoản
  pages/Student.jsx        Cổng học viên
  pages/ManagementPanels.jsx Tài liệu, tiếp nhận, mật khẩu, báo cáo
  pages/Admin.jsx          Dashboard và CRUD
  components/Chatbot.jsx    Khung tư vấn Gemini
  styles.css               Responsive và hệ thống giao diện
server/
  app.js                   API, phân quyền và nghiệp vụ
  db.js                    Schema SQLite, seed, băm mật khẩu
  schemas.js               Kiểm tra dữ liệu với Zod
  seed.js                  Nội dung minh họa và câu hỏi
  migrations.js            Nâng cấp database hiện có
  domain.js                Ràng buộc đăng ký và lịch học
  placement.js             Lượt kiểm tra và chấm điểm
  management.js            Tiếp nhận, tệp và báo cáo Excel
  chat.js                  API Gemini và dữ liệu công khai cho chatbot
public/                    Ảnh, font cục bộ và biểu tượng
data/center.sqlite         Database tự tạo, không đưa vào Git
tests/                     Kiểm thử API và trình duyệt
docs/                      Đặc tả và sơ đồ dữ liệu
```

Ảnh và font được lưu cục bộ, vì vậy website không cần tải Google Fonts hay Unsplash lúc sử dụng. Xem [nguồn tài nguyên](docs/ASSETS.md).

## Dữ liệu và sao lưu

Database mặc định: `data/center.sqlite`. Có thể đổi bằng biến môi trường `DB_PATH`. Khởi động lại server không xóa dữ liệu. Nội dung seed chỉ được tạo một lần; chỉnh nội dung hiện có từ Admin.

Chạy `npm.cmd run backup` để tạo bản sao SQLite nhất quán trong `data/backups/`, kể cả khi server đang chạy. Bản sao bao gồm tệp PDF/DOCX lưu dưới dạng BLOB. Quy trình khôi phục nằm trong [hướng dẫn vận hành](docs/OPERATIONS.md). Kiểm thử dùng database tách biệt.

Database cũ được nâng cấp tự động, giữ dữ liệu và phân tích lịch chữ thành thứ/giờ khi nhận diện được. Admin cần bổ sung phòng học và rà lại lịch cũ không nhận diện được. Các lớp cũ không tự đổi ngày khai giảng.

## Kiểm tra

```powershell
npm.cmd run lint
npm.cmd test
npm.cmd run build
npx.cmd playwright install chromium
npm.cmd run test:e2e
npm.cmd audit --audit-level=moderate
```

Kiểm thử trình duyệt tự mở một server riêng ở cổng 3002, dùng database tạm. Build lại trước khi chạy E2E nếu đã sửa mã nguồn. Ảnh kiểm tra giao diện được xuất trong `test-results/`.

## Phạm vi đồ án

- Tên trung tâm, địa chỉ, nhân sự, học phí, lịch và phản hồi học viên là dữ liệu minh họa. Ảnh chân dung không xác nhận danh tính người được đặt tên.
- Bài test chỉ sàng lọc ngữ pháp/từ vựng; mức A1–B2 là gợi ý minh họa, không phải chứng nhận CEFR hoặc kết quả IELTS.
- Chưa tích hợp thanh toán, email/SMS, khôi phục mật khẩu, xác thực email hay bài thi nghe/nói. Chatbot Gemini cần API key hợp lệ ở backend. Gửi form lưu dữ liệu cho Admin, không gửi email tự động.
- SQLite được chọn để dễ chạy đồ án. React là thư viện giao diện; backend dùng JavaScript/Node.js. Không cần PHP, XAMPP hoặc MySQL cho bản này.
- Bản này phục vụ chạy local. Trước khi dùng thật cần cấu hình triển khai HTTPS, tài khoản quản trị riêng, quy trình khôi phục tài khoản và chính sách bảo vệ dữ liệu. `NODE_ENV=production` bật cookie Secure và ngừng tạo tài khoản mẫu; không tự biến dữ liệu demo hiện có thành dữ liệu thật.

Tài liệu nền tảng: [React](https://react.dev/learn), [Vite](https://vite.dev/guide/), [Node.js SQLite](https://nodejs.org/api/sqlite.html).

## Tài liệu đồ án

- [Báo cáo, use case và kịch bản bảo vệ](docs/REPORT.md)
- [Slide thuyết trình HTML](docs/defense.html) và [bản PDF 10 trang](docs/defense.pdf): HTML mở bằng trình duyệt, phím trái/phải chuyển trang, Ctrl+P xuất PDF.
- [Database và quan hệ](docs/DATABASE.md)
- [Hướng dẫn vận hành và triển khai](docs/OPERATIONS.md)
- [Kết quả kiểm thử](docs/VERIFICATION.md)

CI nằm trong `.github/workflows/ci.yml`, chạy lint, test, build, E2E và audit khi repository được đưa lên GitHub. Chưa phát hành website hoặc chạy CI trên GitHub trong lần nâng cấp này.
