# Tài nguyên giao diện

Ảnh tải từ Unsplash, dùng cho minh họa, không biểu thị trung tâm hoặc giáo viên có thật trong đồ án.

| Tệp          | Ảnh nguồn                                                    |
| ------------ | ------------------------------------------------------------ |
| hero.jpg     | https://images.unsplash.com/photo-1523240795612-9a054b0db644 |
| ielts.jpg    | https://images.unsplash.com/photo-1434030216411-0b793f4b4173 |
| adults.jpg   | https://images.unsplash.com/photo-1522071820081-009f0129c71c |
| kids.jpg     | https://images.unsplash.com/photo-1503676260728-1c00da094a0b |
| teens.jpg    | https://images.unsplash.com/photo-1427504494785-3a9ca7044f45 |
| basics.jpg   | https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8 |
| work.jpg     | https://images.unsplash.com/photo-1521737711867-e3b97375f902 |
| teacher1.jpg | https://images.unsplash.com/photo-1580489944761-15a19d654956 |
| teacher2.jpg | https://images.unsplash.com/photo-1500648767791-00dcc994a43e |
| teacher3.jpg | https://images.unsplash.com/photo-1534528741775-53994a69daeb |

Font **Be Vietnam Pro** từ Google Fonts, bản sao cục bộ trong `public/fonts/`, giấy phép SIL Open Font License tại `public/fonts/OFL.txt`.

Đã bổ sung bản Light 300 từ [Google Fonts](https://raw.githubusercontent.com/google/fonts/main/ofl/bevietnampro/BeVietnamPro-Light.ttf), lưu tại `public/fonts/be-vietnam-300.ttf`. Website tự phục vụ các font từ cùng máy chủ; không cần gọi dịch vụ font bên ngoài khi mở trang. Các nội dung dùng độ đậm 300, 400, 500, 600 và 700; logo chữ tiếp tục dùng bản 800 đã có.

## Thang chữ giao diện

Áp dụng từ bảng tham khảo Avibi do người dùng cung cấp ngày 10/12/2026, điều chỉnh cho website trung tâm ngoại ngữ. Các biến `--text-*`, `--weight-*` và `--leading-*` trong `src/styles.css` dùng chung cho trang công khai, học viên, quản trị và chatbot.

| Thành phần                                 | Cỡ chữ desktop | Cỡ chữ điện thoại | Độ đậm               |
| ------------------------------------------ | -------------- | ----------------- | -------------------- |
| Tiêu đề trang chủ                          | 64px           | 40px              | 500                  |
| Tiêu đề phần                               | 48px           | 32px              | 600                  |
| Tiêu đề thẻ khóa học, giáo viên, tin tức   | 24px           | 24px              | 600                  |
| Mô tả lớn                                  | 18px           | 18px              | 400                  |
| Nội dung, ô nhập liệu, câu trả lời chatbot | 16px           | 16px              | 400                  |
| Menu điều hướng                            | 16px           | 16px              | 500, mục đang mở 600 |
| Nút thao tác chính                         | 15px           | 15px              | 400                  |
| Nhãn form, bảng quản lý, mô tả thẻ         | 14px           | 14px              | 400–600 tùy vai trò  |
| Trạng thái, phụ chú                        | 12–13px        | 12–13px           | 400–600 tùy vai trò  |

Nội dung có giãn dòng 1,7; ô nhập liệu và các thành phần giao diện dùng 1,5. Riêng nội dung và vùng nhập chatbot dùng 1,7, tương ứng 27,2px khi chữ 16px. Tiêu đề lớn có giãn dòng 1,25. Phần giới thiệu đăng nhập dùng Light 300. Ở đây điện thoại tương ứng chiều rộng tối đa 767px; các giá trị rem vẫn tôn trọng cỡ chữ mặc định của trình duyệt.

Menu được thu gọn từ 1190px để giữ chữ dễ đọc. Dưới 520px, liên kết đăng ký tư vấn nằm trong menu; các nút ở phần đầu trang chủ xếp dọc. Bảng dữ liệu giữ vùng cuộn ngang riêng khi nội dung rộng.

## Nguồn minh họa khác

Biểu tượng: **Lucide React**. Logo chữ được tạo bằng CSS; các nét gạch chân là SVG trong mã nguồn.

`teacher4.svg` đến `teacher9.svg` là hình đại diện chữ viết tắt do dự án tạo, không phải ảnh chân dung người thật. Hồ sơ, chứng chỉ và thành tích giáo viên đều là dữ liệu minh họa, không xác nhận thông tin của một cá nhân thực tế.
