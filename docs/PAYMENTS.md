# Thu học phí cho Vinh Languages

## Mở trang học phí trên website

Chọn [Thanh toán học phí](https://vinh-english-center.onrender.com/hoc-vien?tab=payments) ở đầu trang. Đăng nhập bằng tài khoản đã đăng ký lớp. Nếu lớp vừa được duyệt, chọn **Làm mới học phí**. Chọn **Xem và thanh toán** để kiểm tra tên lớp và số tiền trước khi bấm **Thanh toán qua payOS**. Tài khoản Admin mở cùng liên kết sẽ đến mục quản lý học phí.

Khi bật payOS, trang **Đăng ký thành công** hiện mã QR của lớp có học phí ngay khi nhận đơn. Kiểm tra tên lớp và số tiền trước khi xác nhận trong ứng dụng ngân hàng. Nếu đã chuyển tiền, hãy bấm **Kiểm tra giao dịch** và chờ kết quả. Trạng thái thanh toán được cập nhật riêng với việc duyệt lớp.

Khi đăng ký với tư cách khách, giữ trang thanh toán trên cùng trình duyệt. Cookie riêng cho từng đăng ký có hiệu lực một giờ và hết quyền khi liên kết tài khoản. Để xem lại sau đó, cung cấp mã đăng ký cho trung tâm. Admin xác minh và liên kết đúng tài khoản học viên trong **Đăng ký & điểm → Tiếp nhận**. Lớp miễn phí và đăng ký cũ chưa có thông tin học phí không bị thu tự động.

## Dùng thử trên website

Mở [trang thử thanh toán](https://vinh-english-center.onrender.com/thu-thanh-toan) hoặc chọn **Dùng thử thanh toán học phí** ở cuối trang. Không cần đăng nhập hay cài đặt. Chọn một trong hai lớp đã duyệt sẵn.

- **Thanh toán thử** cho phép mô phỏng thành công hoặc hủy. Không có mã QR ngân hàng thật.
- **Chuyển khoản ngân hàng → Đã chuyển khoản** chuyển đơn sang chờ xác nhận. Bấm **Admin → Đối chiếu**, nhập mã giả như `THU-001`, điền đúng số tiền và đánh dấu đã kiểm tra. Sau khi chọn **Xác nhận mô phỏng**, bấm **Học viên** để xem biên nhận.

Trang này dùng lại giao diện học viên và quản lý học phí với hai lớp mẫu trong bộ nhớ của trang. Đổi vai không thay đổi tài khoản đang đăng nhập. Dữ liệu mẫu không gửi tới API thu tiền hay API quản trị. Bấm **Làm lại** hoặc tải lại trang để xóa các thao tác thử. Trên máy chủ production, có thể cho khách dùng thử ngay cả khi chế độ thanh toán thật đang tắt.

## Bấm thử trên máy tính

Mở PowerShell trong thư mục dự án. Nếu vừa tải mã nguồn, chạy `npm.cmd ci` trước. Sau đó chạy

```powershell
npm.cmd run demo:payments
```

Mở [Học phí của tôi](http://127.0.0.1:3015/hoc-vien?tab=payments). Bấm **Tài khoản dùng thử cho đồ án** ở trang đăng nhập để xem tài khoản mẫu. Mở một cửa sổ riêng tư cho Admin để hai tài khoản không dùng chung phiên đăng nhập.

1. Dùng tài khoản học viên. Hai lớp mẫu đã được duyệt. Chọn **Xem học phí → Thanh toán thử** ở lớp đầu tiên. Thử hủy rồi mở lại, chọn **Mô phỏng thành công** và **In biên nhận**.
2. Chọn lớp còn lại. Bấm **Chuyển khoản ngân hàng → Đã chuyển khoản**. Bản thử không cung cấp tài khoản ngân hàng thật. Trạng thái chuyển sang chờ trung tâm xác nhận.
3. Dùng tài khoản quản trị vào [Admin](http://127.0.0.1:3015/admin) → **Học phí**. Chọn đơn chờ đối chiếu, nhập một mã thử như `TEST-20261217`, nhập đúng số tiền, đánh dấu đã đối chiếu rồi bấm **Xác nhận mô phỏng**. Có thể thử từ chối kèm lý do để học viên tạo đơn mới.
4. Học viên bấm **Làm mới** để xem biên nhận. Trong Admin, số tiền thử nằm riêng ở mục **Đã thu mô phỏng**.
5. Dừng bằng Ctrl+C. Chạy lại lệnh để bắt đầu lại từ đầu. Bản thử dùng SQLite trong bộ nhớ, không đọc `.env`, không kết nối Neon, Gemini, ngân hàng hay payOS.

Với máy chủ phát triển thông thường dùng SQLite, học viên đăng ký một lớp mới và chờ Admin duyệt. Khách đăng ký khi chưa đăng nhập cần được Admin liên kết với tài khoản qua **Tiếp nhận học viên**. Các đơn được duyệt trước bản cập nhật hiển thị **Đăng ký cũ** để tránh thu trùng.

## Bật thanh toán thật trên Render

Trong **Admin → Học phí → Hướng dẫn thiết lập**, bạn có thể xem tên biến và địa chỉ webhook của website. Phần này chỉ hiển thị hướng dẫn. Các giá trị bí mật được nhập trực tiếp tại Render.

**Cách nhanh khi chưa có payOS.** Nếu đã có tài khoản ngân hàng nhận học phí, mở [Render Dashboard](https://dashboard.render.com/), chọn dịch vụ `vinh-english-center`, chọn **Environment → Edit → Add variable**. Thêm ba biến `PAYMENT_BANK_NAME`, `PAYMENT_BANK_ACCOUNT`, `PAYMENT_BANK_OWNER` và đặt `PAYMENT_MODE` thành `manual`. Giữ nguyên các biến cũ cùng tệp `database.env`. Chọn **Save and deploy**. [Render hướng dẫn cách cập nhật biến môi trường](https://render.com/docs/configure-environment-variables).

**Để xác nhận tự động bằng QR**, [tạo tài khoản payOS](https://payos.vn/docs/huong-dan-su-dung/tao-tai-khoan-payos/), xác nhận email, [xác thực cá nhân hoặc tổ chức](https://payos.vn/docs/huong-dan-su-dung/xac-thuc-to-chuc/) và [liên kết tài khoản ngân hàng](https://payos.vn/docs/huong-dan-su-dung/ket-noi-tai-khoan-ngan-hang/) đứng tên chủ thể đã xác thực. Chủ tài khoản tự hoàn tất các bước xác minh và kiểm tra chi phí được hiển thị. Tạo kênh thanh toán để nhận tiền, sau đó khai báo các biến và webhook theo hướng dẫn dưới đây. [Tài liệu tích hợp của payOS](https://payos.vn/tich-hop-thanh-toan-payos-bang-ai-vibe-code/) mô tả từng bước tạo kênh.

Dùng máy chủ production với cơ sở dữ liệu riêng, tài khoản quản trị riêng và địa chỉ HTTPS. Không đưa tài khoản demo lên hệ thống thật. Kiểm tra lại học phí từng khóa, thông tin trung tâm, tài khoản nhận tiền và các đăng ký đã có trước khi bật. Bản đồ án có sẵn dữ liệu minh họa.

1. Triển khai phiên bản này với `NODE_ENV=production` và cơ sở dữ liệu PostgreSQL hiện có. Khởi động ứng dụng sẽ tạo các bảng bổ sung. Sao lưu dữ liệu trước khi nâng cấp.
2. Nếu dùng payOS, xác minh tài khoản của trung tâm, tạo kênh nhận tiền trên [my.payos.vn](https://my.payos.vn/) và lấy ba giá trị từ kênh này theo [hướng dẫn chính thức](https://payos.vn/docs/). Kiểm tra điều kiện và phí áp dụng với kênh đã chọn.
3. Đặt các biến bên dưới ở **Render → Web Service → Environment**. Chỉ điền trong môi trường máy chủ, không gửi giá trị bí mật qua chat, không thêm tiền tố `VITE_` và không commit `.env`.
4. Lưu cấu hình và triển khai lại. Với payOS, đăng ký địa chỉ webhook HTTPS bên dưới trong kênh thanh toán và kiểm tra web nhận được thông báo mẫu. Phải dùng đúng tên miền đang chạy bản cập nhật. Nên dùng một kênh riêng cho trung tâm.
5. Kiểm tra mục **Học phí** của Admin và học viên. Với một giao dịch đã được trung tâm cho phép, đối chiếu mã đơn, mã giao dịch và số tiền thực nhận trước khi mở rộng cho học viên.

| Biến máy chủ | Giá trị |
| --- | --- |
| `PAYMENT_MODE` | `both` bật cả hai cách, `manual` chỉ chuyển khoản, `payos` chỉ QR, `off` tắt tạo đơn mới |
| `PAYMENT_PUBLIC_URL` | Tên miền gốc HTTPS, ví dụ `https://vinh-english-center.onrender.com`, không có đường dẫn |
| `PAYOS_CLIENT_ID` | Client ID của kênh payOS |
| `PAYOS_API_KEY` | API Key của kênh payOS |
| `PAYOS_CHECKSUM_KEY` | Checksum Key của cùng kênh |
| `PAYMENT_BANK_NAME` | Tên ngân hàng nhận tiền chuyển trực tiếp |
| `PAYMENT_BANK_ACCOUNT` | Số tài khoản nhận tiền của trung tâm, giữ cả số 0 đầu |
| `PAYMENT_BANK_OWNER` | Tên chủ tài khoản như trên ứng dụng ngân hàng |

Webhook cho tên miền dự án là `https://vinh-english-center.onrender.com/api/payments/payos/webhook`. Nếu thay tên miền, đổi cả URL này lẫn `PAYMENT_PUBLIC_URL`. Website chỉ nhận thông báo bằng POST. Mở địa chỉ này trong trình duyệt bằng GET không kiểm tra được kết nối.

Chế độ `manual` chỉ cần ba biến ngân hàng. Chế độ `payos` dùng tên miền và ba biến payOS. Chế độ `both` cần đủ hai nhóm. Nếu thiếu cấu hình, ứng dụng ngừng nhận đơn mới. Chế độ `demo` chỉ dành cho phát triển hoặc kiểm thử. Trước khi tắt hay đổi kênh nhận tiền, hãy đối soát các đơn đang mở trên kênh cũ. Việc tắt chức năng trên website không tự hủy liên kết trên hệ thống payOS.

## Quy trình đối chiếu

- Khi nhận đăng ký, máy chủ chốt học phí VND trong `tuition_bills`. Học viên có thể mở đơn payOS của chính mình khi lớp đang tuyển sinh. Đơn payOS đang chờ, cần đối soát hoặc đã trả sẽ giữ một chỗ. Chuyển khoản thủ công, lịch và tài liệu vẫn cần được duyệt lớp.
- `payments` lưu các lần thực hiện theo đăng ký. Mỗi đăng ký chỉ có một giao dịch đang chờ, cần kiểm tra hoặc đã trả trong cùng môi trường. Mã giao dịch ngân hàng không được dùng lại để xác nhận đơn khác. Quyết định và người duyệt được ghi vào `audit_logs`.
- Máy chủ dùng [SDK Node.js](https://payos.vn/docs/sdks/back-end/node/) xác thực chữ ký và đối chiếu mã đơn, liên kết, tiền tệ và số tiền. Trang hiển thị trực tiếp mã do [API payOS](https://payos.vn/docs/api/) trả về và có liên kết dự phòng. Mỗi yêu cầu đặt hạn 30 phút. Khi có lượt xem danh mục, máy chủ kiểm tra tối đa 5 đơn chờ duyệt lớp đã đến hạn mỗi phút. Chỉ cho tạo đơn mới sau khi payOS xác nhận đơn cũ đã hủy, hết hạn hoặc thất bại.
- Chuyển khoản trực tiếp luôn dùng đúng nội dung `VINH <mã đơn>`. Nút **Đã chuyển khoản** chỉ báo cho trung tâm. Admin phải xem sao kê, đối chiếu số tiền, nội dung và mã giao dịch thật trước khi xác nhận. Nếu chưa thấy tiền, kiểm tra lại với ngân hàng trước khi từ chối và hướng dẫn học viên.
- Với khoản chuyển thiếu, thừa, nhiều giao dịch cho một đơn hoặc thông tin bất thường, không yêu cầu đóng thêm ngay. Kiểm tra trên payOS và sao kê, sau đó đồng bộ lại. Website hỗ trợ thanh toán toàn bộ học phí một lần. Hoàn tiền, trả góp và phát hành hóa đơn điện tử nằm ngoài chức năng này. Biên nhận là xác nhận nội bộ.

## Kiểm thử

```powershell
node --test tests/manual-payments.test.js tests/payos.test.js
npm.cmd run build
npm.cmd run test:e2e -- tests/browser/payments.spec.js
```

Kiểm thử tự động dùng tài khoản giả và phản hồi ký bằng khóa thử. Bộ kiểm thử không gửi lệnh thu tiền thật.
