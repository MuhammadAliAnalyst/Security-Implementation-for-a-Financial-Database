-- Naya database banayen aur usko use karein
CREATE DATABASE FinancialDB;
GO
USE FinancialDB;
GO



-- CUSTOMERS TABLE
CREATE TABLE Customers (
    CustomerID      VARCHAR(10)     PRIMARY KEY,
    Name            VARCHAR(100)    NOT NULL,
    SSN             VARCHAR(15)     NULL,           -- temporary plain text
    SSN_Encrypted   VARBINARY(256)  NULL,           -- encrypted data ke liye
    CreatedAt       DATETIME        DEFAULT GETDATE()
);

-- ACCOUNTS TABLE
CREATE TABLE Accounts (
    AccountID       VARCHAR(10)     PRIMARY KEY,
    CustomerID      VARCHAR(10)     NOT NULL REFERENCES Customers(CustomerID),
    Balance         DECIMAL(15, 2)  NOT NULL DEFAULT 0.00,
    AccountType     VARCHAR(30)     NOT NULL,
    CreatedAt       DATETIME        DEFAULT GETDATE()
);

-- TRANSACTIONS TABLE
CREATE TABLE Transactions (
    TransactionID       VARCHAR(15)     PRIMARY KEY,
    AccountID           VARCHAR(10)     NOT NULL REFERENCES Accounts(AccountID),
    Amount              DECIMAL(15, 2)  NOT NULL,
    TransactionDate     DATE            NOT NULL,
    CreatedAt           DATETIME        DEFAULT GETDATE()
);

PRINT 'Tables successfully ban gaye hain.';


