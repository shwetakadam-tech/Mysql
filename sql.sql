-- SELECT * FROM Customers limit 2;

--  SELECT * FROM Customers order by id limit 2;

-- SELECT * FROM Customers limit 2 offset 2;
--  
-- CREATE DATABASE BankingDB;

USE BankingDB; 

-- CREATE TABLE Customers
-- (
--     CustomerID INT,
--     FirstName VARCHAR(50),
--     LastName VARCHAR(50),
--     Email VARCHAR(100),
--     Phone VARCHAR(15)
-- );


-- CREATE TABLE Accounts
-- (
--     AccountID INT,
--     AccountType VARCHAR(20),
--     Balance DECIMAL(10,2)
--   
-- );


-- CREATE TABLE Transactions
-- (
--     TransactionID INT,
--     TransactionDate Date,
--     Amount DECIMAL(10,2),
--     TransactionType VARCHAR(20)
--   
-- );

-- DESCRIBE Accounts;
-- DESCRIBE Transactions;


-- CREATE TABLE Branches
-- (
--     BranchID INT,
--     BranchName VARCHAR(100),
--     BranchAddress VARCHAR(200),
--     BranchPhone VARCHAR(15)
--   
-- );

-- CREATE TABLE AccountBranches
-- (
--     AssignmentDate Date
-- );

-- CREATE TABLE Loans
-- (
--     LoanID INT,
--     LoanAmount DECIMAL(10,2),
--     InterestRate DECIMAL(5,2),
--     StartDate DATE,
--     EndDate DATE  
-- );


-- ALTER TABLE Customers
-- ADD DateOfBirth DATE;

-- DESCRIBE Customers;

-- ALTER TABLE Customers
-- MODIFY Phone VARCHAR(20);

-- DESCRIBE Accounts;



--  ALTER TABLE Accounts
--  ADD CONSTRAINT chk_MinBalance
--  CHECK (Balance >= 1000);

-- DROP TABLE AccountBranches;

-- SHOW CREATE TABLE Accounts;

-- ALTER TABLE Customers
-- ADD PRIMARY KEY (CustomerID);

-- DESCRIBE Customers;

-- ALTER TABLE Accounts
-- ADD CustomerID INT;

-- ALTER TABLE Accounts
-- ADD CONSTRAINT FK_Accounts_Customers
-- FOREIGN KEY (CustomerID)
-- REFERENCES Customers(CustomerID);

-- ALTER TABLE Customers
-- MODIFY FirstName VARCHAR(50) NOT NULL;

-- ALTER TABLE Customers
-- ADD CONSTRAINT uq_Email UNIQUE (Email);



SELECT LENGTH('shweta');
SELECT CONCAT('SHWETA','KADAM');
SELECT "John" , "Doe";

SELECT CONCAT("John" , " ", "Doe");

SELECT substring("Shweta",1,5);

SELECT trim("Shweta");

SELECT SUBSTRING(TRIM("Shweta"), 1, 5);

SELECT REPLACE("I Love Insta", "Insta", "Instagram");

SELECT LoanID, CustomerID, LoanAmount,RANK() OVER( ORDER BY LoanAmount DESC) AS LoanRank FROM Loans WHERE CustomerID > 102;

SELECT LoanID, CustomerID, LoanAmount,dense_rank() OVER( ORDER BY LoanAmount DESC) AS LoanRank FROM Loans WHERE CustomerID > 102;

SELECT LoanID, CustomerID, LoanAmount,row_number() OVER( ORDER BY LoanAmount DESC) AS LoanRank FROM Loans;

SELECT LoanID, CustomerID, LoanAmount,row_number() OVER( partition by CustomerID ORDER BY LoanAmount DESC) AS LoanRank FROM Loans;

















