
-- JOINS-- 

-- SELECT
--     a.AccountID, a.AccountType, a.Balance,
--     t.TransactionID,
--     t.TransactionDate,
--     t.TransactionType,
--     t.Amount
-- FROM Accounts a
-- INNER JOIN Transactions t
-- ON a.AccountID = t.AccountID;


-- SELECT
--     a.AccountID, a.AccountType, a.Balance,
--     t.TransactionID,
--     t.TransactionDate,
--     t.TransactionType,
--     t.Amount
-- FROM Accounts a
-- JOIN Transactions t
-- ON a.AccountID = t.AccountID;


SELECT
    a.AccountID, a.AccountType, a.Balance,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID
WHERE t.TransactionType = 'Deposit';

