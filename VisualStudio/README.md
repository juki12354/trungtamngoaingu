# Vinh Languages · Trung tâm ngoại ngữ

Bản thực hành ASP.NET Core MVC dùng C#, Razor, Entity Framework Core và SQL Server. Mở **VinhLanguages.sln** bằng Visual Studio Community 2026. Các ví dụ Web Forms và MVC 5 cho bài 1 nằm riêng trong **Bai01/SoSanh.sln**.

## Sử dụng trên Render

- [Website trực tuyến](https://vinh-languages-mvc.onrender.com/) · [Đăng ký tài khoản](https://vinh-languages-mvc.onrender.com/dang-ky-tai-khoan) · [Quản trị](https://vinh-languages-mvc.onrender.com/dang-nhap?ReturnUrl=%2FAdmin).
- Học viên có thể kiểm tra trình độ, chọn lớp và xem học phí trước khi đăng ký. Chỉ xác nhận trong ứng dụng ngân hàng khi muốn chuyển tiền thật. Để thử bằng tiền mô phỏng, dùng hồ sơ **VinhLanguages-Demo** trên máy.
- Dịch vụ Docker dùng thư mục gốc `VisualStudio/VinhLanguages`, kiểm tra tại `/api/health`. [Render Free](https://render.com/docs/free) có thể tạm nghỉ sau 15 phút không có người truy cập. Khi dịch vụ khởi động lại, tiến trình đối soát tiếp tục kiểm tra đơn payOS đang chờ. Webhook của website React vẫn được giữ nguyên.
- Trên máy, Visual Studio dùng SQL Server. Trên Render, tài khoản, đăng ký, ảnh tải lên, CV, khóa bảo vệ cookie và đơn học phí thuộc schema PostgreSQL `vinh_mvc` trong Neon. Bản này không đồng bộ tài khoản và đơn với React hoặc máy cá nhân. Không sao chép thư mục dữ liệu, mật khẩu hay khóa dịch vụ vào Git.

### Cấu hình khi dựng dịch vụ mới

1. Tạo schema PostgreSQL riêng `vinh_mvc` và cấp quyền USAGE, CREATE trong schema cho tài khoản ứng dụng. Bật xác minh TLS. Chuỗi kết nối dùng định dạng Npgsql. Đặt `ConnectionStrings__Postgres`, `ADMIN_EMAIL` và `ADMIN_PASSWORD` qua môi trường riêng tư khi chạy `dotnet run --no-launch-profile --project VinhLanguages -- --setup-only` lần đầu. Giữ mật khẩu trong kho bảo mật của quản trị viên rồi gỡ hai biến Admin.
2. Dùng Dockerfile của dự án và [Render Secret Files](https://render.com/docs/configure-environment-variables) để cung cấp `/etc/secrets/vinh-mvc.json`. Tệp cấu hình ASP.NET Core gồm các mục `ConnectionStrings:Postgres`, `DataProtectionCertificate` (PFX có khóa riêng, mã hóa Base64), `Gemini:ApiKey`, `Gemini:Model`, `PayOS:Mode`, `PayOS:ClientId`, `PayOS:ApiKey` và `PayOS:ChecksumKey`. Giữ nguyên chứng chỉ qua các lần triển khai để giải mã được cookie. Đặt chế độ `payos` chỉ khi cần thu tiền thật. Tên miền trả về lấy từ Render.
3. Quá trình khởi động chỉ nạp dữ liệu mẫu vào schema trống trong một giao dịch. Nếu thay đổi SQL Server mẫu, chạy `python tests/postgres_seed.py` và kiểm tra với `python tests/postgres_seed.py --check`. Thay đổi schema đã có dữ liệu cần kịch bản nâng cấp riêng. Không xóa schema để triển khai lại.
4. GitHub Actions kiểm tra bản phát hành Linux với PostgreSQL tạm và thanh toán mô phỏng. Sau khi triển khai, xác nhận trang chủ, đăng nhập và lớp còn chỗ. Khi cần quay lại bản cũ, chọn bản triển khai thành công trước đó của dịch vụ MVC trong Render và giữ nguyên dữ liệu Neon.

## Chạy dự án chính

1. Máy cần Visual Studio với workload **ASP.NET and web development**, SDK .NET 10 và SQL Server hỗ trợ Windows Authentication. Trên máy hiện tại, dịch vụ **SQL Server (SQLEXPRESS01)** đang phục vụ cơ sở dữ liệu **VinhLanguages_Practice**.
2. Nếu chuyển máy, mở `VinhLanguages/appsettings.json` và đổi phần máy chủ trong `DefaultConnection`. Ví dụ, với SQL Express mặc định, viết `Server=.\\SQLEXPRESS`. Giữ nguyên tên cơ sở dữ liệu. Tài khoản Windows cần quyền tạo cơ sở dữ liệu trong lần chạy đầu.
3. Mở `VinhLanguages.sln`, chọn cấu hình **Debug** và cấu hình chạy **VinhLanguages**. Nhấn **Ctrl+F5** để chạy [website](http://localhost:5286/). Nếu cổng 5286 đã có bản chạy thử, chọn **VinhLanguages-5287** trong danh sách bên cạnh nút chạy để dùng [cổng 5287](http://localhost:5287/). Có thể dùng `dotnet run --project VinhLanguages` từ thư mục này.
4. Trong môi trường Development, `Data/PracticeDatabase.cs` khởi tạo các bảng và dữ liệu mẫu khi chưa có. Thông tin quản trị ban đầu lưu riêng trên máy. Nhấn **Windows + R** và nhập `%LOCALAPPDATA%\VinhLanguagesPractice\Admin.txt`. Dòng 2 là email và dòng 3 là mật khẩu ngẫu nhiên. Dùng chúng tại [Cổng quản trị](http://localhost:5286/dang-nhap?ReturnUrl=%2FAdmin) hoặc chọn **Đăng nhập → Quản trị viên**. Quyền truy cập phụ thuộc vào tài khoản trong SQL Server. Tùy chọn **Ghi nhớ email** chỉ lưu địa chỉ email trong trình duyệt. Không nộp tệp mật khẩu.
5. Tạo tài khoản học viên tại [Đăng ký tài khoản](http://localhost:5286/dang-ky-tai-khoan). Mở một cửa sổ riêng tư cho tài khoản còn lại để dễ trình diễn hai vai trò.

## Đối chiếu 13 bài

| Bài | Cách áp dụng cho trung tâm | Nơi xem |
|---|---|---|
| 1 | So sánh sự kiện Web Forms, MVC 5 và ASP.NET Core MVC | `Bai01/README.md`, `VinhLanguages.sln` |
| 2 | Thiết kế quan hệ, nhập mẫu, kiểm tra khóa ngoại, sao lưu và phục hồi | `VinhLanguages/SQL/01-Schema.sql` đến `04-BackupRestore.sql` |
| 3 | Tách bố cục công khai và Admin, tệp ảnh, font và CSS trong wwwroot | `Views/Shared/_Layout.cshtml`, `Areas/Admin/Views/Shared/_LayoutAdmin.cshtml` |
| 4 | Đọc các bảng SQL qua CenterContext và dựng menu hai cấp từ tb_Menu | `Models/CenterContext.cs`, `ViewComponents/MenuTopViewComponent.cs` |
| 5 | ViewComponent hiển thị khóa học và bài viết | `ViewComponents/CourseViewComponent.cs`, `BlogViewComponent.cs` |
| 6 | Danh mục 16 ngôn ngữ, khóa nổi bật, 6 khóa mới, bộ lọc và phân trang | [Trang chủ](http://localhost:5286/), [Khóa học](http://localhost:5286/khoa-hoc) |
| 7 | Đường dẫn có tên khóa, ảnh, lịch, nhận xét và khóa liên quan | [IELTS Foundation](http://localhost:5286/khoa-hoc/1), `Utilities/Function.cs` |
| 8 | Chi tiết bài viết, bình luận khi đã đăng nhập | [Tin tức](http://localhost:5286/tin-tuc/1), `Controllers/BlogController.cs` |
| 9 | Thêm, sửa, xóa, sắp xếp, ẩn hiện menu | [Menu Admin](http://localhost:5286/Admin/Menus) |
| 10 | Quản trị khóa học, học phí, ngôn ngữ, giáo viên và trạng thái | [Khóa học Admin](http://localhost:5286/Admin/Courses) |
| 11 | Tải ảnh, chọn ảnh đại diện, bộ sưu tập, trình soạn thảo Summernote | [Thư viện ảnh](http://localhost:5286/Admin/file-manager), trang sửa khóa học |
| 12 | Gửi bằng AJAX, lưu tb_Contact và đánh dấu đã đọc | [Liên hệ](http://localhost:5286/lien-he), [Hộp thư](http://localhost:5286/Admin/Contacts) |
| 13 | Đăng ký, đăng nhập, phân quyền, đăng xuất và chuyển hướng | `Controllers/AccountController.cs`, [Admin](http://localhost:5286/Admin) |

## Trình diễn luồng nghiệp vụ

- Mở [kiểm tra trình độ](http://localhost:5286/kiem-tra) và chọn ngôn ngữ. Mỗi bậc có 3 câu. Trả lời đúng ít nhất 2 câu thì được xét lên bậc kế tiếp. Kết quả chỉ để gợi ý khóa và ca học. Đăng nhập trước khi làm để lưu kết quả.
- Học viên chọn [lịch khai giảng](http://localhost:5286/lich-khai-giang) hoặc [gói học thử 1K](http://localhost:5286/khoa-hoc/100), gửi đăng ký và xem trạng thái chờ. Học phí được chốt theo giá tại lúc đăng ký.
- Admin vào [Đăng ký học](http://localhost:5286/Admin/Enrollments), duyệt khi còn chỗ. Với khách, xác minh danh tính và liên kết tài khoản theo email. Học viên mở lại [Lớp của tôi](http://localhost:5286/hoc-vien) để xem lịch sau khi duyệt.
- Admin thêm một khóa mới rồi vào [Lớp học](http://localhost:5286/Admin/Classes) để mở ca. Thử sửa menu, thay ảnh và kiểm tra kết quả ngoài trang chủ.
- Mở SSMS, kết nối `.\SQLEXPRESS01`, chạy `03-Check.sql`. Trong **Database Diagrams**, chọn các bảng của VinhLanguages_Practice để xem liên kết. `04-BackupRestore.sql` tạo tệp mới trong thư mục sao lưu mặc định và phục hồi thử vào VinhLanguages_RestoreCheck nếu chưa tồn tại.

## Mô hình dữ liệu

| Bảng | Khóa và nghiệp vụ |
|---|---|
| tb_Menu | ParentId liên kết ngược với Id để dựng menu con. SortOrder và IsActive điều khiển hiển thị. |
| tb_Account | Email duy nhất. Role phân quyền Admin hoặc Student. PasswordHash là mật khẩu đã băm. |
| tb_Category, tb_Teacher | Mã ngôn ngữ và hồ sơ giảng viên. |
| tb_Course, tb_CourseImage | CategoryId, TeacherId liên kết khóa học với ngôn ngữ và giảng viên. CourseId liên kết bộ ảnh. Duration tính bằng tuần, Tuition tính bằng đồng. |
| tb_Class, tb_Enrollment | Lớp thuộc một khóa, có giảng viên, lịch và sĩ số. Đăng ký liên kết ClassId và AccountId, có thể để trống tài khoản lúc khách gửi. |
| tb_Blog, tb_Review | Bài viết có AuthorId. Một phản hồi thuộc một khóa học hoặc một bài viết. |
| tb_Question, tb_Result | Câu hỏi và kết quả xếp lớp cùng tham chiếu ngôn ngữ. Kết quả liên kết tài khoản và khóa gợi ý. |
| tb_Contact | Thư tư vấn có thể gửi khi chưa có tài khoản, IsRead ghi nhận trạng thái đọc. |
| tb_Payment | EnrollmentId gắn với đăng ký. Mã đơn, liên kết payOS và mã giao dịch có ràng buộc duy nhất. IsDemo tách đơn thử khỏi tiền thực thu. |
| tb_TeacherApplication, tb_TeacherCv | Hồ sơ gắn với người ứng tuyển, ngôn ngữ và người xét duyệt. Tệp CV lưu riêng trong SQL Server theo ApplicationId. |
| tb_TeacherAssessment | Lưu từng lần giao đề, cấp độ, người giao, bài làm và điểm. Khi giao đề mới, đề trước được đóng. |

## Ba chức năng mở rộng

Khi chạy dự án trên máy ở chế độ Development, ứng dụng tự chạy `05-Payments.sql` và `06-Recruitment.sql` trong giao dịch khởi tạo. Cơ sở dữ liệu đã có được bổ sung bảng mới. Giữ nguyên dữ liệu cũ. Mở lại sơ đồ SSMS và thêm bốn bảng trên nếu đã lưu sơ đồ trước đó.

### Hỏi trợ lý Vinh

Tại [trang chủ](http://localhost:5286/), bấm **Hỏi trợ lý Vinh** và thử hỏi “Có lớp tiếng Nhật buổi tối không?”. Máy chủ lấy dữ liệu công khai về khóa học, học phí, giáo viên và chỗ trống từ SQL Server. Khi Gemini không phản hồi, trợ lý dùng dữ liệu tra cứu tại trung tâm. Các trang làm bài, hồ sơ và thanh toán ẩn khung chat. Tránh nhập thông tin cá nhân vào tin nhắn.

Trên máy khác, nhấp phải dự án **VinhLanguages** trong Visual Studio rồi chọn **Manage User Secrets**. Điền khóa của bạn ở `Gemini:ApiKey`. Có thể đặt tên mô hình ở `Gemini:Model`. Khởi động lại sau khi sửa. Không đưa khóa vào Git, JavaScript, tệp nộp bài hay ảnh chụp màn hình.

### Đăng ký và nộp học phí

1. Chọn một lớp trong [gói học thử 1.000 đồng](http://localhost:5286/khoa-hoc/100). Sau khi gửi đăng ký, trang học phí tự hiện mã QR. Học viên mở lại đơn từ [Lớp của tôi](http://localhost:5286/hoc-vien#hoc-phi). Khách được xem đơn trong cùng phiên trình duyệt tối đa 60 phút khi chưa liên kết tài khoản.
2. Kiểm tra nhãn trên biểu mẫu. **Thanh toán thật qua payOS** có nghĩa là xác nhận trong ứng dụng ngân hàng sẽ chuyển tiền thật, kể cả với lớp 1.000 đồng. Gửi biểu mẫu chỉ tạo đơn. Nếu cần trình diễn trên lớp, chọn hồ sơ **VinhLanguages-Demo** ở cổng 5287. Hồ sơ này luôn tạo mã thử và có nút **Mô phỏng thanh toán thành công**.
3. Admin mở [Học phí](http://localhost:5286/Admin/Payments) để lọc theo học viên, mã đơn hoặc trạng thái. Tiền thử không được cộng vào thực thu. Mở [Đăng ký học](http://localhost:5286/Admin/Enrollments) để duyệt lớp rồi kiểm tra lịch ở tài khoản học viên.
4. Với payOS thật, máy chủ giữ chỗ khi tạo đơn, dùng giá đã lưu trong đăng ký và kiểm tra chữ ký, mã đơn, liên kết, số tiền, mã giao dịch. Trình duyệt chỉ hiển thị trạng thái từ máy chủ. Đơn chưa rõ kết quả cần được kiểm tra trên payOS trước khi thu thêm tiền. Hệ thống kiểm tra lại các đơn quá hạn ngay cả khi đóng trang thanh toán.

### Thu học phí trên máy Visual Studio

- Hồ sơ **VinhLanguages** ở cổng 5286 và **VinhLanguages-5287** ở cổng 5287 đọc cấu hình tài khoản Windows khi chạy Development. Kênh đã cài trên máy trung tâm dùng `PayOS:ProtectedChannel` trong User Secrets, mã hóa bằng Windows DPAPI. Chỉ tài khoản Windows đã thiết lập mới giải mã được. Bản ZIP không mang theo khóa. Khi chưa cấu hình kênh, bản Development mặc định chạy mô phỏng.
- MVC dùng chung kênh với React, giữ nguyên webhook trên Render. MVC tạo mã đơn 14 chữ số riêng. Học viên thấy trạng thái từ SQL Server, trang kiểm tra lại sau mỗi 15 giây. Khi đóng tab, tiến trình MVC tiếp tục kiểm tra các đơn chờ theo từng nhóm sau mỗi 30 giây. Nếu tắt ứng dụng, việc đối soát tiếp tục khi chạy lại. Lịch lớp vẫn cần Admin duyệt riêng.
- Trên máy khác, dùng **Manage User Secrets** của dự án để cấu hình `PayOS:ClientId`, `PayOS:ApiKey`, `PayOS:ChecksumKey`, `PayOS:Mode` bằng `payos` và `PayOS:PublicUrl` bằng `http://localhost:5286`. Development chỉ cho phép HTTP trên địa chỉ loopback tại cổng 5286 hoặc 5287. Nếu thay đổi kênh, xử lý hết các đơn đang chờ trước rồi bỏ giá trị `PayOS:ProtectedChannel` cũ khi chuyển sang bộ khóa khác.
- Kiểm tra kết nối bằng lệnh `dotnet run --project VinhLanguages --launch-profile VinhLanguages -- --check-payos` từ thư mục VisualStudio. Nhập mã đơn đã có và số tiền nguyên tính bằng đồng, cách nhau bằng khoảng trắng. Công cụ chỉ đọc và xác minh dữ liệu payOS. Không nhập mật khẩu, khóa API hoặc mã OTP.

### Cấu hình thu thật trên máy chủ MVC

Khi triển khai Production, dùng tên miền HTTPS của bản MVC và đặt các giá trị sau trong phần bí mật của máy chủ. Giữ nguyên webhook của React nếu hai ứng dụng dùng chung kênh.

| Biến môi trường | Giá trị cần cấu hình |
|---|---|
| `PayOS__ClientId`, `PayOS__ApiKey`, `PayOS__ChecksumKey` | Ba thông tin lấy từ kênh thanh toán của trung tâm |
| `PayOS__PublicUrl` | Địa chỉ gốc HTTPS của bản MVC, ví dụ `https://ngoaingu.example.org` |
| `AllowedHosts` | Tên miền thực tế của máy chủ MVC, ví dụ `ngoaingu.example.org` |
| `PayOS__Mode` | `payos` để bật thu, `off` để tắt. Production mặc định tắt. |
| `Gemini__ApiKey`, `Gemini__Model` | Khóa và tên mô hình Gemini cho máy chủ |

Nếu dùng kênh riêng cho MVC, có thể cấu hình webhook tại `https://<tên-miền-MVC>/api/payments/payos/webhook`. Đường dẫn này kiểm tra chữ ký payOS. Trong Production, cấu hình `ConnectionStrings__DefaultConnection` và chuẩn bị sẵn SQL Server cùng tài khoản quản trị. Bộ khởi tạo dữ liệu mẫu chỉ chạy ở Development. Xem [tài liệu API payOS](https://payos.vn/docs/api/).

### Tuyển dụng giáo viên

1. Người ứng tuyển đăng nhập, mở [Ứng tuyển giáo viên](http://localhost:5286/ung-tuyen), chọn ngôn ngữ và cấp độ, kê khai bằng cấp, kinh nghiệm rồi gửi CV PDF hoặc DOCX tối đa 5 MB.
2. Admin vào [Tuyển dụng](http://localhost:5286/Admin/Recruitment), đối chiếu CV và chứng chỉ rồi chọn trình độ phù hợp. Hệ thống lấy câu hỏi của tối đa ba bậc liên tiếp, trộn đáp án và kèm hai bài tự luận sư phạm có thể tùy chỉnh. Admin ghi căn cứ giao đề. Nếu giao lại, cần ghi lý do.
3. Ứng viên mở lại hồ sơ, bấm bắt đầu, làm bài trong 60 phút và nộp bài. Trang hỗ trợ lưu nháp. Khi hết thời gian mà chưa nộp, cần liên hệ trung tâm để giao lại đề.
4. Trắc nghiệm chiếm 30 điểm. Admin chấm 70 điểm còn lại theo năng lực ngôn ngữ, thiết kế bài giảng và phản hồi học viên. Ứng viên xem kết quả cùng nhận xét. Ghi chú nội bộ chỉ dành cho Admin. Duyệt CV không tự cấp quyền quản trị hoặc công bố thông tin ứng viên.

## Thực hành lại và giới hạn

- Cấu trúc SQL là nguồn tạo dữ liệu. Chạy `Scaffold.ps1` trong PowerShell để sinh bộ model đối chiếu Database First vào thư mục tạm. Mã chạy dùng model đặt tên tiếng Anh, ánh xạ rõ tới tên bảng SQL. Không ghi đè model đang dùng.
- Khi dịch vụ đang mở, chạy `python tests/public.py` và `python tests/admin.py` để kiểm tra trang công khai, quản lý menu, khóa học và ảnh. Chỉ chạy trên dữ liệu thực hành.
- Nếu đã cài Node.js, gói `playwright` và Chromium của Playwright, chạy `node tests/ui.cjs` trong thư mục chứa solution để kiểm tra giao diện ở 6 chiều rộng từ 320 đến 1.440 px. Bài này dùng tài khoản Admin cục bộ, chặn truy cập bên ngoài và không gửi đăng ký lớp. Mặc định dùng cổng 5286. Đặt `$env:VINH_TEST_PORT='5287'` để thử trên cổng 5287.
- Bản này dùng trình quản lý ảnh riêng và Summernote, giới hạn tệp tải lên, dùng PasswordHasher của ASP.NET Core cho mật khẩu, phân quyền bằng cookie và kiểm tra biểu mẫu. Mẫu trang được thiết kế cho Vinh Languages. Các gói thư viện và cách triển khai chi tiết có thay đổi so với tài liệu.
- Với kiểm thử đăng ký và nộp học phí, chạy `dotnet run --project VinhLanguages --launch-profile VinhLanguages-Demo` rồi đặt `$env:VINH_TEST_PORT='5287'` ở cửa sổ PowerShell kiểm thử. Chạy `python tests/accounts.py` và `python tests/payments.py`. Các bài này kiểm tra chế độ demo trước khi tạo dữ liệu có mã ngẫu nhiên. Dùng `python tests/recruitment.py 5287` và `python tests/chat.py --port 5287` để kiểm tra tuyển dụng và chat. Thêm `--live` cho bài chat để gửi một câu hỏi tới Gemini.
- `dotnet run --project tests/GatewayChecks` kiểm tra chữ ký và giao thức ngoại tuyến. `dotnet run --project tests/TuitionChecks` kiểm tra giữ chỗ, giao dịch và thông báo lặp bằng máy chủ payOS giả lập với SQL Server thực hành trên máy này, tự dọn bản ghi thử. Hai bài không tạo đơn tại payOS.
- Tài khoản, đăng ký và giao dịch đang dùng trên Render không được sao chép. Mã nguồn React và dịch vụ Render vận hành riêng.
