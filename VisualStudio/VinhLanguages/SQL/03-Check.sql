-- Mở SSMS, kết nối bằng Windows Authentication rồi chạy cả tệp.
USE VinhLanguages_Practice;
SELECT t.name AS Bang, SUM(p.rows) AS SoDong
FROM sys.tables t JOIN sys.partitions p ON t.object_id=p.object_id
WHERE p.index_id IN (0,1) GROUP BY t.name ORDER BY t.name;
SELECT OBJECT_NAME(k.parent_object_id) AS BangCon, COL_NAME(k.parent_object_id,k.parent_column_id) AS Cot,
       OBJECT_NAME(k.referenced_object_id) AS BangCha, COL_NAME(k.referenced_object_id,k.referenced_column_id) AS Khoa
FROM sys.foreign_key_columns k ORDER BY BangCon, Cot;
DBCC CHECKCONSTRAINTS WITH ALL_CONSTRAINTS;
SELECT c.Name AS KhoaHoc, cat.Name AS NgonNgu, s.Name AS MaLop, t.Name AS GiaoVien,
       c.Tuition AS HocPhi, s.Schedule AS Ca, s.StartDate AS KhaiGiang, s.Capacity-COUNT(e.Id) AS ChoTrong
FROM dbo.tb_Class s
JOIN dbo.tb_Course c ON s.CourseId=c.Id
JOIN dbo.tb_Category cat ON cat.Id=c.CategoryId
JOIN dbo.tb_Teacher t ON t.Id=s.TeacherId
LEFT JOIN dbo.tb_Enrollment e ON e.ClassId=s.Id AND
    (e.Status='Confirmed' OR (e.Status='Pending' AND EXISTS(
        SELECT 1 FROM dbo.tb_Payment p WHERE p.EnrollmentId=e.Id AND p.IsDemo=0 AND p.Status<>'Cancelled')))
WHERE c.IsActive=1 AND s.IsActive=1
GROUP BY c.Name,cat.Name,s.Name,t.Name,c.Tuition,s.Schedule,s.StartDate,s.Capacity
ORDER BY s.StartDate,s.Name;
SELECT e.Id,e.FullName,e.Status,c.Name,s.Schedule,e.Tuition
FROM dbo.tb_Enrollment e JOIN dbo.tb_Class s ON s.Id=e.ClassId JOIN dbo.tb_Course c ON c.Id=s.CourseId;
SELECT Id,Subject,CreatedAt,IsRead FROM dbo.tb_Contact ORDER BY Id DESC;
-- Không lấy nội dung CV, đề thi, dữ liệu ngân hàng hay câu trả lời cá nhân.
SELECT p.OrderCode, p.EnrollmentId, p.Amount, p.IsDemo, p.Status, p.PaidAt, e.Status AS TrangThaiLop
FROM dbo.tb_Payment p JOIN dbo.tb_Enrollment e ON p.EnrollmentId=e.Id ORDER BY p.Id DESC;
SELECT a.Id, c.Name AS NgonNgu, a.Level, a.Status, exam.Id AS MaDe, exam.Status AS BaiThi, exam.Score, exam.Total
FROM dbo.tb_TeacherApplication a JOIN dbo.tb_Category c ON c.Id=a.CategoryId
JOIN dbo.tb_TeacherCv cv ON cv.ApplicationId=a.Id
LEFT JOIN dbo.tb_TeacherAssessment exam ON exam.ApplicationId=a.Id ORDER BY a.Id DESC, exam.Id DESC;
