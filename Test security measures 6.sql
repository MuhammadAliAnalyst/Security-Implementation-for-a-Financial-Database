USE FinancialDB;
GO

PRINT '====== TEST 1: RBAC - Auditor ka Test ======';
-- Hum SQL ko bolte hain ke "Fard karo main auditor hoon"
EXECUTE AS USER = 'auditor_user';
BEGIN TRY
    SELECT TOP 1 * FROM Customers;
    PRINT '❌ FAIL: Auditor ko data nazar aa gaya (Yeh nahi hona chahiye tha)';
END TRY
BEGIN CATCH
    PRINT '✅ PASS: Auditor ko Customers ka data dekhne se rok diya gaya!';
END CATCH;
REVERT; -- Wapis apne asli Admin account mein aa jayein
GO

PRINT '====== TEST 2: RBAC - Teller ka Test ======';
EXECUTE AS USER = 'teller_user';
BEGIN TRY
    DELETE FROM Accounts WHERE AccountID = 'A000001';
    PRINT '❌ FAIL: Teller ne account delete kar diya (Yeh nahi hona chahiye tha)';
END TRY
BEGIN CATCH
    PRINT '✅ PASS: Teller ko Accounts delete karne se rok diya gaya!';
END CATCH;
REVERT;
GO

PRINT '====== TEST 3: Encryption Check ======';
OPEN SYMMETRIC KEY SSN_EncryptionKey DECRYPTION BY CERTIFICATE FinancialCert;

SELECT TOP 3 
    CustomerID, 
    SSN_Encrypted AS [Encrypted_Data (Hidden)], 
    CONVERT(VARCHAR(15), DECRYPTBYKEY(SSN_Encrypted)) AS [Decrypted_Data (Visible)]
FROM Customers;

CLOSE SYMMETRIC KEY SSN_EncryptionKey;
GO

PRINT '====== ALL TESTS COMPLETE! ======';