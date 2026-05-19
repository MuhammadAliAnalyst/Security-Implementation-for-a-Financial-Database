
--------Step 1: Master Key aur Certificate Banayein

USE FinancialDB;
GO

-- 1. Master Key banayein (Yeh sabse bari chabi hai)
CREATE MASTER KEY ENCRYPTION BY PASSWORD = 'MasterKey@Bank2025!';
GO

-- 2. Ek Certificate banayein
CREATE CERTIFICATE FinancialCert
    WITH SUBJECT = 'Financial DB SSN Encryption Certificate';
GO

-- 3. Symmetric Key banayein (Yeh wo chabi hai jo SSN ko lock karegi)
CREATE SYMMETRIC KEY SSN_EncryptionKey
    WITH ALGORITHM = AES_256
    ENCRYPTION BY CERTIFICATE FinancialCert;
GO


-----------Step 2: Existing SSNs ko Encrypt Karein---------------

USE FinancialDB;
GO

-- 4. Chabi (Symmetric Key) ko open karein taake hum data encrypt kar sakein
OPEN SYMMETRIC KEY SSN_EncryptionKey
    DECRYPTION BY CERTIFICATE FinancialCert;

-- 5. Data ko encrypt kar ke SSN_Encrypted column mein update karein
UPDATE Customers
SET SSN_Encrypted = ENCRYPTBYKEY(KEY_GUID('SSN_EncryptionKey'), SSN);

-- 6. Kaam hone ke baad chabi band (close) kar dein
CLOSE SYMMETRIC KEY SSN_EncryptionKey;
GO


-----------Step 3: Test Karein ke kya Encryption Sahi Hui?---------
USE FinancialDB;
GO

-- Chabi open karein
OPEN SYMMETRIC KEY SSN_EncryptionKey DECRYPTION BY CERTIFICATE FinancialCert;

-- Data check karein (Original vs Encrypted vs Decrypted)
SELECT TOP 5 
    CustomerID, 
    Name, 
    SSN AS Original_Plain_Text, 
    SSN_Encrypted AS Hidden_Gibberish, 
    CONVERT(VARCHAR(15), DECRYPTBYKEY(SSN_Encrypted)) AS Decrypted_Text
FROM Customers;

-- Chabi close karein
CLOSE SYMMETRIC KEY SSN_EncryptionKey;
GO


-----------Purana Plain-Text SSN Column Delete Karein---

USE FinancialDB;
GO

ALTER TABLE Customers DROP COLUMN SSN;
GO

PRINT 'SSN Encryption successfully complete ho gayi hai!';



select * from [dbo].[Customers];