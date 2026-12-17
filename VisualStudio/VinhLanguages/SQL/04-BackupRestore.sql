-- Sao lưu với tên mới. Chỉ phục hồi vào bản sao, không ghi đè cơ sở dữ liệu hiện tại.
USE master;
SET NOCOUNT ON;
DECLARE @dir nvarchar(500)=CONVERT(nvarchar(500),SERVERPROPERTY('InstanceDefaultBackupPath'));
DECLARE @data nvarchar(500)=CONVERT(nvarchar(500),SERVERPROPERTY('InstanceDefaultDataPath'));
DECLARE @log nvarchar(500)=CONVERT(nvarchar(500),SERVERPROPERTY('InstanceDefaultLogPath'));
IF RIGHT(@dir,1)<>N'\' SET @dir+=N'\';
IF RIGHT(@data,1)<>N'\' SET @data+=N'\';
IF RIGHT(@log,1)<>N'\' SET @log+=N'\';
DECLARE @bak nvarchar(900)=@dir+N'VinhLanguages_Practice_'+FORMAT(GETDATE(),'yyyyMMdd_HHmmss')+N'.bak';
DECLARE @mdf nvarchar(900)=@data+N'VinhLanguages_RestoreCheck.mdf';
DECLARE @ldf nvarchar(900)=@log+N'VinhLanguages_RestoreCheck_log.ldf';
BACKUP DATABASE VinhLanguages_Practice TO DISK=@bak WITH COPY_ONLY,CHECKSUM;
IF @@ERROR<>0 RETURN;
RESTORE VERIFYONLY FROM DISK=@bak WITH CHECKSUM;
IF @@ERROR<>0 RETURN;
SELECT @bak AS BackupPath;
IF DB_ID('VinhLanguages_RestoreCheck') IS NULL
BEGIN
    RESTORE DATABASE VinhLanguages_RestoreCheck FROM DISK=@bak WITH
        MOVE 'VinhLanguages_Practice' TO @mdf,
        MOVE 'VinhLanguages_Practice_log' TO @ldf, RECOVERY, CHECKSUM;
    EXEC('SELECT COUNT(*) AS RestoredCourses FROM VinhLanguages_RestoreCheck.dbo.tb_Course');
END
ELSE PRINT N'Bản sao đã tồn tại, chỉ sao lưu mới và kiểm tra tệp.';
