-- Chạy trong cơ sở dữ liệu VinhLanguages_Practice mới tạo.
-- Ứng dụng chạy tệp này và 02-Sample.sql trong cùng giao dịch khi khởi tạo.
CREATE TABLE dbo.tb_Menu (
 Id int IDENTITY PRIMARY KEY, Title nvarchar(100) NOT NULL, Url nvarchar(300) NOT NULL,
 ParentId int NULL REFERENCES dbo.tb_Menu(Id), SortOrder int NOT NULL, IsActive bit NOT NULL,
 CHECK (ParentId IS NULL OR Id <> ParentId)
);
CREATE TABLE dbo.tb_Account (
 Id int IDENTITY PRIMARY KEY, FullName nvarchar(120) NOT NULL, Email nvarchar(254) NOT NULL UNIQUE,
 Phone nvarchar(20) NOT NULL, PasswordHash nvarchar(400) NOT NULL, Role nvarchar(24) NOT NULL,
 IsActive bit NOT NULL, CreatedAt datetime2 NOT NULL,
 CHECK (Role IN ('Admin','Student'))
);
CREATE TABLE dbo.tb_Category (
 Id int IDENTITY PRIMARY KEY, Name nvarchar(100) NOT NULL, Code nvarchar(8) UNIQUE NOT NULL
);
CREATE TABLE dbo.tb_Teacher (
 Id int IDENTITY PRIMARY KEY, Name nvarchar(150) NOT NULL, Image nvarchar(300) NOT NULL,
 Bio nvarchar(max) NOT NULL, Degree nvarchar(max) NOT NULL, Achievements nvarchar(max) NOT NULL, Experience int NOT NULL
);
CREATE TABLE dbo.tb_Course (
 Id int IDENTITY PRIMARY KEY, Name nvarchar(180) NOT NULL,
 CategoryId int NOT NULL REFERENCES dbo.tb_Category(Id), TeacherId int NOT NULL REFERENCES dbo.tb_Teacher(Id),
 Level nvarchar(100) NOT NULL, Duration int NOT NULL CHECK (Duration>0), Lessons int NOT NULL CHECK (Lessons>0),
 Tuition int NOT NULL CHECK (Tuition>=0), Image nvarchar(300) NOT NULL,
 Description nvarchar(2000) NOT NULL, Details nvarchar(max) NOT NULL, IsActive bit NOT NULL,
 IsFeatured bit NOT NULL, CreatedAt datetime2 NOT NULL
);
CREATE INDEX IX_Course_Category ON dbo.tb_Course(CategoryId,IsActive);
CREATE TABLE dbo.tb_CourseImage (
 Id int IDENTITY PRIMARY KEY, CourseId int NOT NULL REFERENCES dbo.tb_Course(Id) ON DELETE CASCADE,
 Url nvarchar(300) NOT NULL, UNIQUE(CourseId,Url)
);
CREATE TABLE dbo.tb_Class (
 Id int IDENTITY PRIMARY KEY, Name nvarchar(90) NOT NULL UNIQUE, CourseId int NOT NULL REFERENCES dbo.tb_Course(Id),
 TeacherId int NOT NULL REFERENCES dbo.tb_Teacher(Id), StartDate datetime2 NOT NULL, EndDate datetime2 NOT NULL,
 Schedule nvarchar(200) NOT NULL, Campus nvarchar(120) NOT NULL, Room nvarchar(60) NOT NULL,
 Capacity int NOT NULL CHECK(Capacity>0), IsActive bit NOT NULL, CHECK(EndDate>=StartDate)
);
CREATE INDEX IX_Class_Course ON dbo.tb_Class(CourseId,StartDate);
CREATE TABLE dbo.tb_Enrollment (
 Id int IDENTITY PRIMARY KEY, AccountId int NULL REFERENCES dbo.tb_Account(Id), ClassId int NOT NULL REFERENCES dbo.tb_Class(Id),
 FullName nvarchar(120) NOT NULL, Email nvarchar(254) NOT NULL, Phone nvarchar(20) NOT NULL, Birthday datetime2 NULL,
 Note nvarchar(2000) NOT NULL, Tuition int NOT NULL CHECK(Tuition>=0), Status nvarchar(20) NOT NULL, CreatedAt datetime2 NOT NULL,
 CHECK(Status IN ('Pending','Confirmed','Cancelled'))
);
CREATE UNIQUE INDEX UX_Enrollment_Email ON dbo.tb_Enrollment(ClassId,Email) WHERE Status<>N'Cancelled';
CREATE UNIQUE INDEX UX_Enrollment_Account ON dbo.tb_Enrollment(ClassId,AccountId) WHERE Status<>N'Cancelled' AND AccountId IS NOT NULL;
CREATE TABLE dbo.tb_Blog (
 Id int IDENTITY PRIMARY KEY, Title nvarchar(210) NOT NULL, Image nvarchar(max) NOT NULL,
 Summary nvarchar(max) NOT NULL, Content nvarchar(max) NOT NULL, Category nvarchar(max) NOT NULL,
 AuthorId int NOT NULL REFERENCES dbo.tb_Account(Id), CreatedAt datetime2 NOT NULL, IsActive bit NOT NULL
);
CREATE TABLE dbo.tb_Review (
 Id int IDENTITY PRIMARY KEY, AccountId int NULL REFERENCES dbo.tb_Account(Id),
 CourseId int NULL REFERENCES dbo.tb_Course(Id), BlogId int NULL REFERENCES dbo.tb_Blog(Id),
 FullName nvarchar(120) NOT NULL, Content nvarchar(2000) NOT NULL, Stars int NOT NULL CHECK(Stars BETWEEN 1 AND 5),
 IsActive bit NOT NULL, CreatedAt datetime2 NOT NULL,
 CHECK ((CourseId IS NULL AND BlogId IS NOT NULL) OR (CourseId IS NOT NULL AND BlogId IS NULL))
);
CREATE TABLE dbo.tb_Contact (
 Id int IDENTITY PRIMARY KEY, FullName nvarchar(120) NOT NULL, Email nvarchar(254) NOT NULL, Phone nvarchar(20) NOT NULL,
 Subject nvarchar(200) NOT NULL, Message nvarchar(3000) NOT NULL, IsRead bit NOT NULL, CreatedAt datetime2 NOT NULL
);
CREATE TABLE dbo.tb_Question (
 Id int IDENTITY PRIMARY KEY, CategoryId int NOT NULL REFERENCES dbo.tb_Category(Id), Level nvarchar(40) NOT NULL,
 Prompt nvarchar(max) NOT NULL, Options nvarchar(max) NOT NULL CHECK(ISJSON(Options)=1), Answer int NOT NULL CHECK(Answer BETWEEN 0 AND 3)
);
CREATE TABLE dbo.tb_Result (
 Id int IDENTITY PRIMARY KEY, AccountId int NOT NULL REFERENCES dbo.tb_Account(Id),
 CategoryId int NOT NULL REFERENCES dbo.tb_Category(Id), CourseId int NULL REFERENCES dbo.tb_Course(Id),
 Score int NOT NULL, Total int NOT NULL, Level nvarchar(40) NOT NULL, CreatedAt datetime2 NOT NULL, CHECK (Score BETWEEN 0 AND Total)
);
