<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="VinhWebForms.CoursePage" %>
<!doctype html>
<html lang="vi">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Vinh Languages · ASP.NET Web Forms</title>
  <style>
    body { margin:0; padding:9vh 6vw; background:#f1f7f2; color:#103e34; font:17px/1.6 "Segoe UI",sans-serif }
    main { max-width:650px; margin:auto }
    h1 { font-size:clamp(32px,6vw,52px); line-height:1.1; letter-spacing:-1px }
    small { color:#075b43; font-weight:700; letter-spacing:1.5px }
    article { background:white; padding:24px 32px; border-left:5px solid #efb945; border-radius:14px; margin-top:30px }
    h2 { margin:0 }
    a { display:inline-block; background:#075b43; color:white; padding:12px 20px; border-radius:9px; text-decoration:none }
  </style>
</head>
<body>
<main>
  <small>VINH LANGUAGES · BÀI 01</small>
  <h1>ASP.NET Web Forms</h1>
  <p>Khi trang tải, sự kiện Page_Load gán dữ liệu khóa học cho các điều khiển trên trang.</p>
  <form id="course" runat="server">
  <article>
    <h2><asp:Label ID="CourseName" runat="server" /></h2>
    <p><asp:Label ID="Description" runat="server" /></p>
    <a href="http://localhost:5286/khoa-hoc">Xem khóa học tại trung tâm →</a>
  </article>
  </form>
  <p>Bật dự án ASP.NET Core MVC trong VinhLanguages.sln để mở danh sách khóa học.</p>
</main>
</body>
</html>
