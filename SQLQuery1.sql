use gttm_40

select * from Humans
select * from Roles

DECLARE @ROLE_ID INT = 9
DECLARE @ROLE_NAME NVARCHAR(32) = 'lolosuper_admin'
DECLARE @NAME NVARCHAR(32) = 'Даник'
DECLARE @SURNAME NVARCHAR(32) = 'БМВ'
DECLARE @LOGIN NVARCHAR(32) = 'BMWE39'
DECLARE @EMAIL NVARCHAR(100) = 'asdasdsadasd@gmail.com'
DECLARE @ROLE INT = 9
DECLARE @PASSWORD NVARCHAR(100) = 'vahsdbfbdabcvv'
DECLARE @BIRTHDATE DATE = '2001-01-01'

begin transaction 
	begin try 
	insert into Roles values(@ROLE_ID, @ROLE_NAME)
	insert into Humans values(@NAME, @SURNAME, @LOGIN, @EMAIL, @ROLE, @PASSWORD, @BIRTHDATE)
	commit transaction 
	print 'the following entry has been added :'
	select  * from select_for_trigger()
	end try
		begin catch
		rollback transaction;-- откат транзакции
        SELECT
		ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage,
        ERROR_LINE() AS ErrorLine;
	end catch

    --PRINT 'Номер ошибки: ' + CAST(ERROR_NUMBER() AS VARCHAR(30));
    --PRINT 'Содержание ошибки: ' + ERROR_MESSAGE();
    --THROW;

CREATE TRIGGER log_trigger_Humans

ON Humans 

AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON; 

    DECLARE @Action VARCHAR(20);
    DECLARE @Time DATETIME = GETDATE();

    IF EXISTS(SELECT * FROM inserted) AND EXISTS(SELECT * FROM deleted)
        SET @Action = 'UPDATE';
    ELSE IF EXISTS(SELECT * FROM inserted)
        SET @Action = 'INSERT';
    ELSE
        SET @Action = 'DELETE';

    SELECT 
        'Таблица была изменена' AS [Message],
        @Action AS [Performed_Action],
        @Time AS [Action_Time];
END;


CREATE TRIGGER log_trigger_Humans_v2

ON Humans 

AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON; 

    DECLARE @Action VARCHAR(20);
    DECLARE @Time DATETIME = GETDATE();
    DECLARE @USER NVARCHAR(32) = CURRENT_USER;

    IF EXISTS(SELECT * FROM inserted) AND EXISTS(SELECT * FROM deleted)
        SET @Action = 'UPDATE';
    ELSE IF EXISTS(SELECT * FROM inserted)
        SET @Action = 'INSERT';
    ELSE
        SET @Action = 'DELETE';

    SELECT 
        'Таблица была изменена' AS [Message],
        @Action AS [Performed_Action],
        @Time AS [Action_Time],
        @USER AS [CURRENT_USER];
END;
