# Bài 01 · So sánh ba mô hình ASP.NET

Mở `SoSanh.sln` bằng Visual Studio Community 2026 với workload ASP.NET and web development, .NET Framework 4.8 targeting pack và IIS Express. Chọn **Restore NuGet Packages**, sau đó **Build Solution**. Nhấp phải project muốn xem, chọn **Set as Startup Project** và nhấn **Ctrl+F5**.

| Project | Địa chỉ mặc định | Theo dõi cách trang nhận dữ liệu |
|---|---|---|
| VinhWebForms | [Web Forms](http://localhost:53481/) | `Default.aspx.cs` xử lý sự kiện `Page_Load` và gán nội dung cho hai điều khiển `Label` trong `Default.aspx`. |
| VinhMvc5 | [MVC 5](http://localhost:53482/) | `Global.asax.cs` khai báo đường dẫn. `HomeController.Index` tạo đối tượng `Course` và truyền cho Razor trong `Views/Home/Index.cshtml`. |
| VinhLanguages | [ASP.NET Core MVC](http://localhost:5286/) | Mở riêng `..\VinhLanguages.sln`. `Program.cs` đăng ký dịch vụ và kết nối SQL Server. Controller truy vấn dữ liệu qua Entity Framework Core và chuyển cho Razor. |

Hai ví dụ đầu dùng cùng nội dung mẫu để đối chiếu mã nguồn. Để mở nút **Xem khóa học tại trung tâm**, chạy thêm solution chính ở cổng 5286.
