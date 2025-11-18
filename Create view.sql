--Question 2
-- Connect the Transaction table to the Type description
CREATE VIEW TransactionWithType AS
SELECT t.TxNbr, t.AccountNbr, t.TxTypeCode, tt.TxTypeDescript, t.TxDate, t.Amount AS TxAmount, t.RefNbr
FROM TRANSACTION t
JOIN TX_TYPE tt ON t.TxTypeCode = tt.TxTypeCode;

-- Joining the Client and Account tables via the Owns table
CREATE VIEW ClientAccountDetails AS
SELECT c.ClientNbr, c.FName, c.LName, a.AccountNbr, a.Balance
FROM CLIENT c
LEFT JOIN OWNS o ON c.ClientNbr = o.ClientNbr
LEFT JOIN ACCOUNT a ON o.AccountNbr = a.AccountNbr;

-- Connect deposit and withdrawal transactions to bank branches and bill payment and debit purchase or return transactions to merchants
CREATE VIEW TransactionDetails AS
SELECT t.TxNbr, t.AccountNbr, t.TxTypecode, t.TxDate, t.Amount AS TxAmount,
       CASE
           WHEN t.TxTypeCode IN ('D', 'W') THEN bb.BranchName
           WHEN t.TxTypeCode IN ('B', 'P', 'R') THEN m.MerchantName
       END AS RefName
FROM TRANSACTION t
LEFT JOIN BANK_BRANCH bb ON t.RefNbr = bb.BranchNbr AND t.TxTypeCode IN ('D', 'W')
LEFT JOIN MERCHANT m ON t.RefNbr = m.MerchantNbr AND t.TxTypeCode IN ('B', 'P', 'R');

-- Display the contents of view 1
SELECT * FROM TransactionWithType;

-- Display the contents of view 2
SELECT * FROM ClientAccountDetails;

-- Display the contents of view 3
SELECT * FROM TransactionDetails;
COMMIT;
