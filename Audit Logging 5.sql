-------Step 1: Audit Log ka Table Banayein (CCTV ka DVR)---------
USE FinancialDB;
GO

CREATE TABLE AuditLog (
    AuditID         INT             IDENTITY(1,1) PRIMARY KEY,
    TableName       VARCHAR(50)     NOT NULL,
    OperationType   VARCHAR(10)     NOT NULL,   -- INSERT / UPDATE / DELETE
    RecordID        VARCHAR(20)     NULL,
    ChangedBy       VARCHAR(100)    NOT NULL DEFAULT SYSTEM_USER, -- Kisne change kiya
    ChangeTimestamp DATETIME        NOT NULL DEFAULT GETDATE(),   -- Kab change kiya
    OldValues       NVARCHAR(MAX)   NULL,       -- Purana data (JSON format mein)
    NewValues       NVARCHAR(MAX)   NULL        -- Naya data (JSON format mein)
);
GO


---Step 2: Triggers Banayein (Cameras lagayein)-------
USE FinancialDB;
GO

-- 1. INSERT Trigger (Jab koi nayi transaction add ho)
CREATE TRIGGER trg_Transactions_Insert
ON Transactions
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO AuditLog (TableName, OperationType, RecordID, ChangedBy, NewValues)
    SELECT 
        'Transactions', 'INSERT', i.TransactionID, SYSTEM_USER,
        (SELECT i.TransactionID, i.AccountID, i.Amount, i.TransactionDate FOR JSON PATH, WITHOUT_ARRAY_WRAPPER)
    FROM inserted i;
END;
GO

-- 2. UPDATE Trigger (Jab koi transaction change ho)
CREATE TRIGGER trg_Transactions_Update
ON Transactions
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO AuditLog (TableName, OperationType, RecordID, ChangedBy, OldValues, NewValues)
    SELECT 
        'Transactions', 'UPDATE', i.TransactionID, SYSTEM_USER,
        (SELECT d.TransactionID, d.AccountID, d.Amount, d.TransactionDate FOR JSON PATH, WITHOUT_ARRAY_WRAPPER),
        (SELECT i.TransactionID, i.AccountID, i.Amount, i.TransactionDate FOR JSON PATH, WITHOUT_ARRAY_WRAPPER)
    FROM inserted i
    JOIN deleted d ON i.TransactionID = d.TransactionID;
END;
GO

-- 3. DELETE Trigger (Jab koi transaction delete ho)
CREATE TRIGGER trg_Transactions_Delete
ON Transactions
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO AuditLog (TableName, OperationType, RecordID, ChangedBy, OldValues)
    SELECT 
        'Transactions', 'DELETE', d.TransactionID, SYSTEM_USER,
        (SELECT d.TransactionID, d.AccountID, d.Amount, d.TransactionDate FOR JSON PATH, WITHOUT_ARRAY_WRAPPER)
    FROM deleted d;
END;
GO




----------------


USE FinancialDB;
GO

-- A) Ek nayi fake transaction daalein
INSERT INTO Transactions (TransactionID, AccountID, Amount, TransactionDate) 
VALUES ('T9999998', 'A000001', 100.00, GETDATE());

-- B) Us transaction ke paisay (Amount) change karein
UPDATE Transactions SET Amount = 999.00 WHERE TransactionID = 'T9999998';

-- C) Us transaction ko delete kar dein
DELETE FROM Transactions WHERE TransactionID = 'T9999998';

-- D) Ab apna Audit Log check karein (Sabse oopar latest change hoga)
SELECT TOP 5 * FROM AuditLog ORDER BY ChangeTimestamp DESC;
GO