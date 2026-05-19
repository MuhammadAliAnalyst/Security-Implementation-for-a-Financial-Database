USE FinancialDB;
GO

-- Customers view
CREATE VIEW vw_Customers AS 
SELECT CustomerID, Name, SSN FROM Customers;
GO

-- Accounts view
CREATE VIEW vw_Accounts AS 
SELECT AccountID, CustomerID, Balance, AccountType FROM Accounts;
GO

-- Transactions view
CREATE VIEW vw_Transactions AS 
SELECT TransactionID, AccountID, Amount, TransactionDate FROM Transactions;
GO


USE FinancialDB;
GO

---------------------------------------------------------------------------------

-- Customers load karein
BULK INSERT vw_Customers
FROM 'C:\Users\Muhammad Ali\Downloads\Project_3\customers.csv'
WITH (FIELDTERMINATOR = ',', ROWTERMINATOR = '\n', FIRSTROW = 2, TABLOCK);
GO

-- Accounts load karein
BULK INSERT vw_Accounts
FROM 'C:\Users\Muhammad Ali\Downloads\Project_3\accounts.csv'
WITH (FIELDTERMINATOR = ',', ROWTERMINATOR = '\n', FIRSTROW = 2, TABLOCK);
GO

-- Transactions load karein
BULK INSERT vw_Transactions
FROM 'C:\Users\Muhammad Ali\Downloads\Project_3\transactions.csv'
WITH (FIELDTERMINATOR = ',', ROWTERMINATOR = '\n', FIRSTROW = 2, TABLOCK);
GO

---------------------------------------------------------------------------------


SELECT COUNT(*) AS CustomerCount FROM Customers;
SELECT COUNT(*) AS AccountCount FROM Accounts;
SELECT COUNT(*) AS TransactionCount FROM Transactions;