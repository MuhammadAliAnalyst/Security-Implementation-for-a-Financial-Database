USE FinancialDB;
GO

-- 1. Database Roles Banayein
CREATE ROLE db_admin;
CREATE ROLE db_teller;
CREATE ROLE db_auditor;
GO

-- 2. Permissions Assign Karein

-- ADMIN: Isko har table par full control (Create, Read, Update, Delete) hai
GRANT SELECT, INSERT, UPDATE, DELETE ON Customers TO db_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON Accounts TO db_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON Transactions TO db_admin;

-- TELLER: Accounts aur Transactions add/edit kar sakta hai, lekin Customers sirf dekh sakta hai
GRANT SELECT, INSERT, UPDATE ON Accounts TO db_teller;
GRANT SELECT, INSERT ON Transactions TO db_teller;
GRANT SELECT ON Customers TO db_teller;

-- AUDITOR: Sirf Accounts aur Transactions dekh sakta hai (Read-only)
GRANT SELECT ON Transactions TO db_auditor;
GRANT SELECT ON Accounts TO db_auditor;

-- Auditor ko Customers ka data (jaise SSN) dekhne ki sakht manahi hai (DENY)
DENY SELECT ON Customers TO db_auditor;
GO



----------------------------------------------------------------------
------Logins aur Users Banayein
USE FinancialDB;
GO

-- 3. SQL Server Logins Banayein (Passwords ke sath)
CREATE LOGIN admin_user WITH PASSWORD = 'Admin@Secure123!';
CREATE LOGIN teller_user WITH PASSWORD = 'Teller@Secure123!';
CREATE LOGIN auditor_user WITH PASSWORD = 'Auditor@Secure123!';
GO

-- 4. In Logins ko FinancialDB ke andar Users banayein
CREATE USER admin_user FOR LOGIN admin_user;
CREATE USER teller_user FOR LOGIN teller_user;
CREATE USER auditor_user FOR LOGIN auditor_user;
GO




----------------------Users ko Roles assign karein----------------------------------
USE FinancialDB;
GO

-- 5. Users ko Roles mein Add karein
ALTER ROLE db_admin ADD MEMBER admin_user;
ALTER ROLE db_teller ADD MEMBER teller_user;
ALTER ROLE db_auditor ADD MEMBER auditor_user;
GO

PRINT 'RBAC Setup Successfully Complete Ho Gaya Hai!';