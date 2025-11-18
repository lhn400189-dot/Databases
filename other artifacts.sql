--Question 3
-- 1.List of only the Accounts that have multiple Clients associated
SELECT AccountNbr FROM OWNS GROUP BY AccountNbr HAVING COUNT(ClientNbr) > 1;

-- 2.Provide an alphabetic list by last name of all Clients showing their full name (e.g., Bob Barlow),
-- with the number of Accounts they hold and the total balance of those Accounts
WITH AccountBalances AS (
    SELECT AccountNbr, SUM(Balance) AS TotalBalance
    FROM TRANSACTION
    GROUP BY AccountNbr
)

SELECT c.LName || ', ' || c.FName AS FullName,
       COUNT(o.AccountNbr) AS NumAccounts,
       NVL(SUM(ab.TotalBalance), 0) AS TotalBalance
FROM CLIENT c
LEFT JOIN OWNS o ON c.ClientNbr = o.ClientNbr
LEFT JOIN AccountBalances ab ON o.AccountNbr = ab.AccountNbr
GROUP BY c.LName, c.FName
ORDER BY c.LName, c.FName;

-- 3.Provide a count and total amount of Transactions for each Type description
SELECT tt.TxTypeDescript,
       COUNT(t.TxNbr) AS TxCount,
       SUM(t.Amount) AS TotalAmount
FROM TRANSACTION t
JOIN TX_TYPE tt ON t.TxTypeCode = tt.TxTypeCode
GROUP BY tt.TxTypeDescript;

-- 4.List of each Account showing the first Transaction date, type, and amount.
WITH FirstTransactions AS (
    SELECT AccountNbr, MIN(TxDate) AS FirstTxDate
    FROM TRANSACTION
    GROUP BY AccountNbr
)
-- Use of a link to obtain the type and amount of the first transaction
SELECT ft.AccountNbr,
       ft.FirstTxDate,
       t.TxTypeCode AS FirstTxType,
       t.Amount AS FirstTxAmount
FROM FirstTransactions ft
JOIN TRANSACTION t
  ON ft.AccountNbr = t.AccountNbr
 AND ft.FirstTxDate = t.TxDate;

-- 5.Count and Total Amount for each Transaction Type within each Account
SELECT AccountNbr,
       TxTypeCode,
       COUNT(TxNbr) AS TxCount,
       SUM(Amount) AS TotalAmount
FROM TRANSACTION
GROUP BY AccountNbr, TxTypeCode;
