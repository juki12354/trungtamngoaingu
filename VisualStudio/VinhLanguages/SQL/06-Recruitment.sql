-- Dùng trong cùng giao dịch nâng cấp với các bảng thực hành.
IF OBJECT_ID(N'dbo.tb_TeacherApplication', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.tb_TeacherApplication (
        Id int IDENTITY PRIMARY KEY,
        AccountId int NOT NULL REFERENCES dbo.tb_Account(Id),
        CategoryId int NOT NULL REFERENCES dbo.tb_Category(Id),
        [Level] nvarchar(40) NOT NULL,
        Name nvarchar(150) NOT NULL, Email nvarchar(254) NOT NULL, Phone nvarchar(20) NOT NULL,
        Qualifications nvarchar(3000) NOT NULL, Experience int NOT NULL CHECK(Experience BETWEEN 0 AND 60),
        CoverLetter nvarchar(3000) NOT NULL, FileName nvarchar(180) NOT NULL,
        [Status] nvarchar(20) NOT NULL CHECK([Status] IN ('submitted','test_assigned','review','approved','rejected')),
        Feedback nvarchar(3000) NOT NULL, InternalNote nvarchar(3000) NOT NULL,
        LanguageUse int NULL CHECK(LanguageUse BETWEEN 0 AND 20),
        LessonPlanning int NULL CHECK(LessonPlanning BETWEEN 0 AND 30),
        FeedbackSkill int NULL CHECK(FeedbackSkill BETWEEN 0 AND 20),
        ReviewedBy int NULL REFERENCES dbo.tb_Account(Id), ReviewedAt datetime2 NULL,
        CreatedAt datetime2 NOT NULL, UpdatedAt datetime2 NOT NULL, [Version] rowversion,
        CHECK(ReviewedBy IS NULL OR ReviewedBy <> AccountId),
        CHECK([Status] <> N'approved' OR (ReviewedBy IS NOT NULL AND LanguageUse IS NOT NULL AND LessonPlanning IS NOT NULL AND FeedbackSkill IS NOT NULL))
    );
    CREATE UNIQUE INDEX UX_TeacherApplication_Active ON dbo.tb_TeacherApplication(AccountId, CategoryId)
        WHERE [Status] <> N'rejected';
END;

IF OBJECT_ID(N'dbo.tb_TeacherCv', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.tb_TeacherCv (
        ApplicationId int PRIMARY KEY REFERENCES dbo.tb_TeacherApplication(Id),
        Content varbinary(max) NOT NULL CHECK(DATALENGTH(Content) BETWEEN 1 AND 5242880)
    );
END;

IF OBJECT_ID(N'dbo.tb_TeacherAssessment', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.tb_TeacherAssessment (
        Id int IDENTITY PRIMARY KEY,
        ApplicationId int NOT NULL REFERENCES dbo.tb_TeacherApplication(Id),
        CategoryId int NOT NULL REFERENCES dbo.tb_Category(Id), [Level] nvarchar(40) NOT NULL,
        Basis nvarchar(2000) NOT NULL, Reason nvarchar(1000) NOT NULL,
        [Status] nvarchar(20) NOT NULL CHECK([Status] IN ('assigned','started','submitted','superseded')),
        CreatedBy int NOT NULL REFERENCES dbo.tb_Account(Id), CreatedAt datetime2 NOT NULL,
        StartedAt datetime2 NULL, SubmittedAt datetime2 NULL,
        Questions nvarchar(max) NOT NULL CHECK(ISJSON(Questions) = 1),
        LessonTask nvarchar(2000) NOT NULL, FeedbackTask nvarchar(2000) NOT NULL,
        Answers nvarchar(max) NOT NULL CHECK(ISJSON(Answers) = 1),
        Lesson nvarchar(max) NOT NULL, Correction nvarchar(max) NOT NULL,
        Score int NULL, Total int NOT NULL CHECK(Total > 0), [Version] rowversion,
        CHECK(Score BETWEEN 0 AND Total),
        CHECK([Status] <> N'submitted' OR (StartedAt IS NOT NULL AND SubmittedAt IS NOT NULL AND Score IS NOT NULL))
    );
    CREATE INDEX IX_TeacherAssessment_Application ON dbo.tb_TeacherAssessment(ApplicationId,Id DESC);
END;
