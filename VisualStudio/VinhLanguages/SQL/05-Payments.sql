-- Mỗi lần tạo mã QR là một đơn. Giữ lại lịch sử khi hủy hoặc hết hạn.
IF OBJECT_ID(N'dbo.tb_Payment',N'U') IS NULL
BEGIN
    CREATE TABLE dbo.tb_Payment (
        Id int IDENTITY PRIMARY KEY,
        EnrollmentId int NOT NULL REFERENCES dbo.tb_Enrollment(Id),
        OrderCode bigint NOT NULL UNIQUE,
        Amount int NOT NULL CHECK (Amount > 0),
        IsDemo bit NOT NULL,
        Status nvarchar(16) NOT NULL CHECK (Status IN (N'Pending',N'Paid',N'Review',N'Cancelled')),
        PaymentLinkId nvarchar(120) NULL,
        CheckoutUrl nvarchar(1024) NULL,
        QrCode nvarchar(2048) NULL,
        Reference nvarchar(200) NULL,
        CreatedAt datetime2 NOT NULL,
        ExpiresAt datetime2 NOT NULL,
        PaidAt datetime2 NULL,
        CHECK ((Status = N'Paid' AND PaidAt IS NOT NULL AND (IsDemo=1 OR (Reference IS NOT NULL AND PaymentLinkId IS NOT NULL)))
               OR (Status <> N'Paid' AND PaidAt IS NULL))
    );
    CREATE UNIQUE INDEX UX_Payment_Active ON dbo.tb_Payment(EnrollmentId,IsDemo) WHERE Status <> N'Cancelled';
    CREATE UNIQUE INDEX UX_Payment_Link ON dbo.tb_Payment(PaymentLinkId) WHERE PaymentLinkId IS NOT NULL;
    CREATE UNIQUE INDEX UX_Payment_Reference ON dbo.tb_Payment(Reference) WHERE Reference IS NOT NULL;
END;