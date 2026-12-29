
Insert INTO Customers
 (CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES (101,'Rahul', 'Sharma', 'rahul@gmail.com', '9876543210', '1998-04-15');


SELECT * FROM Customers
WHERE CustomerID = 101;

SET SQL_SAFE_UPDATES=0;

UPDATE Customers
SET Phone='9999999999'
WHERE CustomerID=101;

UPDATE Customers
SET Email='rahul.sharma@gmail.com'
WHERE CustomerID=101;

 SELECT * FROM Customers
 WHERE CustomerID = 101;

DELETE FROM Transactions
WHERE TransactionID = 302;

DELETE FROM Accounts
WHERE AccountID = 202;

 
 
--  Display customers sorted by LastName

SELECT *
FROM Customers
ORDER BY LastName ASC;

-- -- 2. Retrieve top 5 transactions with highest amount 

SELECT *
FROM Transactions
ORDER BY Amount DESC
LIMIT 5;





