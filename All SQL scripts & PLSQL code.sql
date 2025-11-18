-- Question 1
-- create client table
CREATE TABLE CLIENT (
    ClientNbr INT PRIMARY KEY,
    FName VARCHAR(50),
    LName VARCHAR(50),
    Street VARCHAR(100),
    City VARCHAR(50),
    Prov VARCHAR(50),
    PostCd VARCHAR(10),
    Phone VARCHAR(20),
    Email VARCHAR(100)
);

-- Creating a Sequence of CLIENT Tables
CREATE SEQUENCE ClientSeq START WITH 10001;

-- Create ACCOUNT table
CREATE TABLE ACCOUNT (
    AccountNbr INT PRIMARY KEY ,
    Balance DECIMAL(10,2) default 0
);

-- Sequence to create ACCOUNT table
CREATE SEQUENCE AccountSeq START WITH 1000001;

-- Create OWNS table
CREATE TABLE OWNS (
    ClientNbr INT,
    AccountNbr INT,
    PRIMARY KEY (ClientNbr,AccountNbr),
    FOREIGN KEY (ClientNbr) REFERENCES CLIENT(ClientNbr),
    FOREIGN KEY (AccountNbr) REFERENCES ACCOUNT(AccountNbr)
);

-- Create TX_TYPE table
CREATE TABLE TX_TYPE (
    TxTypeCode CHAR(1) PRIMARY KEY,
    TxTypeDescript VARCHAR(50)
);

-- Create the TRANSACTION table
CREATE TABLE TRANSACTION (
    TxNbr INT PRIMARY KEY,
    TxTypeCode CHAR(1),
    AccountNbr INT,
    Amount DECIMAL(10,2),
    TxDate DATE,
    TxTime VARCHAR2(5),
    RefNbr INT,
    Balance DECIMAL(10,2),
    Notes VARCHAR2(255),
    FOREIGN KEY (AccountNbr) REFERENCES ACCOUNT(AccountNbr),
    FOREIGN KEY (TxTypeCode) REFERENCES TX_TYPE(TxTypeCode)
);

-- Sequence for creating the TRANSACTION table
CREATE SEQUENCE TxSeq START WITH 1;

-- Create BANK_BRANCH table
CREATE TABLE BANK_BRANCH (
    BranchNbr INT PRIMARY KEY,
    BranchName VARCHAR(100)
);

-- Create the MERCHANT table
CREATE TABLE MERCHANT (
    MerchantNbr INT PRIMARY KEY,
    MerchantName VARCHAR(100)
);

-- Insert TX type data
INSERT INTO TX_TYPE (TxTypeCode, TxTypeDescript) VALUES ('D', 'Deposit');
INSERT INTO TX_TYPE (TxTypeCode, TxTypeDescript) VALUES ('W', 'Withdrawal');
INSERT INTO TX_TYPE (TxTypeCode, TxTypeDescript) VALUES ('B', 'Bill Payment');
INSERT INTO TX_TYPE (TxTypeCode, TxTypeDescript) VALUES ('P', 'Purchase');
INSERT INTO TX_TYPE (TxTypeCode, TxTypeDescript) VALUES ('R', 'Return');
INSERT INTO TX_TYPE (TxTypeCode, TxTypeDescript) VALUES ('X', 'Invalid Type');

SELECT * FROM TX_TYPE;
COMMIT;

-- Insert CLIENT data
INSERT INTO CLIENT (ClientNbr, FName, LName, Street, City, Prov, PostCd, Phone, Email)
VALUES (CLIENTSEQ.nextval, 'Michael', 'Johnson', '101 Elm St', 'Springfield', 'IL', '62704', '555-6789', 'michael.johnson@example.com');

INSERT INTO CLIENT (ClientNbr, FName, LName, Street, City, Prov, PostCd, Phone, Email)
VALUES (CLIENTSEQ.nextval, 'Emily', 'Davis', '202 Oak St', 'Madison', 'WI', '53703', '555-9876', 'emily.davis@example.com');

INSERT INTO CLIENT (ClientNbr, FName, LName, Street, City, Prov, PostCd, Phone, Email)
VALUES (CLIENTSEQ.nextval, 'Christopher', 'Martinez', '303 Pine St', 'Austin', 'TX', '73301', '555-1234', 'christopher.martinez@example.com');

INSERT INTO CLIENT (ClientNbr, FName, LName, Street, City, Prov, PostCd, Phone, Email)
VALUES (CLIENTSEQ.nextval, 'Jessica', 'Garcia', '404 Birch St', 'Seattle', 'WA', '98101', '555-4321', 'jessica.garcia@example.com');

INSERT INTO CLIENT (ClientNbr, FName, LName, Street, City, Prov, PostCd, Phone, Email)
VALUES (CLIENTSEQ.nextval, 'Daniel', 'Lee', '505 Maple St', 'Denver', 'CO', '80201', '555-5678', 'daniel.lee@example.com');

INSERT INTO CLIENT (ClientNbr, FName, LName, Street, City, Prov, PostCd, Phone, Email)
VALUES (CLIENTSEQ.nextval, 'Laura', 'Wilson', '606 Cedar St', 'Boston', 'MA', '02101', '555-8765', 'laura.wilson@example.com');

SELECT * FROM CLIENT;
COMMIT;

-- Insert account data
INSERT INTO ACCOUNT (AccountNbr, Balance) VALUES (ACCOUNTSEQ.nextval, 0);
INSERT INTO ACCOUNT (AccountNbr, Balance) values (ACCOUNTSEQ.nextval, 0);
INSERT INTO ACCOUNT (AccountNbr, Balance) VALUES (ACCOUNTSEQ.nextval, 0);
INSERT INTO ACCOUNT (AccountNbr, Balance) values (ACCOUNTSEQ.nextval, 0);
INSERT INTO ACCOUNT (AccountNbr, Balance) VALUES (ACCOUNTSEQ.nextval, 0);
INSERT INTO ACCOUNT (AccountNbr, Balance) values (ACCOUNTSEQ.nextval, 0);

SELECT * FROM ACCOUNT;
COMMIT;

--INSERT OWNS data
INSERT INTO OWNS (ClientNbr, AccountNbr) VALUES (10001,1000001);
INSERT INTO OWNS (ClientNbr, AccountNbr) VALUES (10002,1000001);
INSERT INTO OWNS (ClientNbr, AccountNbr) VALUES (10003,1000002);
INSERT INTO OWNS (ClientNbr, AccountNbr) VALUES (10004,1000002);
INSERT INTO OWNS (ClientNbr, AccountNbr) VALUES (10005,1000003);
INSERT INTO OWNS (ClientNbr, AccountNbr) VALUES (10006,1000004);

SELECT * FROM OWNS;
COMMIT;


-- Insert Transaction data
INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (1, 'X', 1000001, 123.45, TO_DATE('2019-05-01', 'YYYY-MM-DD'), '12:00' , 101, NULL, 'ERROR no such TxType');

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (3, 'D', 1000001, 345.67, TO_DATE('2019-05-01', 'YYYY-MM-DD'), '12:00' , 111, NULL, 'ERROR no such Branch');

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (4, 'D', 1000001, 100.00, TO_DATE('2019-05-01', 'YYYY-MM-DD'),  '10:00' , 101, 100.00, NULL);

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (5, 'D', 1000001, 200.00, TO_DATE('2019-05-11', 'YYYY-MM-DD'),  '11:00', 101, 300.00, NULL);

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (6, 'D', 1000001, 300.00, TO_DATE('2019-05-21', 'YYYY-MM-DD'),  '12:00' , 101, 600.00, NULL);

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (7, 'W', 1000001, 50.00, TO_DATE('2009-05-29', 'YYYY-MM-DD'), '10:00' , 102, 550.00, 'Two tx same day diff time');

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (8, 'W', 1000001, 75.00, TO_DATE('2009-05-29', 'YYYY-MM-DD'),  '11:00' , 103, 475.00, 'Two tx same day diff time');

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (9, 'D', 1000001, 123.45, TO_DATE('2019-06-15', 'YYYY-MM-DD'),  '13:00' , 101, 598.45, NULL);

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (10, 'D', 1000002, 1000.00, TO_DATE('2019-05-15', 'YYYY-MM-DD'),  '09:00' , 104, 1000.00, NULL);

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (11, 'W', 1000002, 456.78, TO_DATE('2019-05-15', 'YYYY-MM-DD'),  '09:05' , 104, 543.22, NULL);

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (12, 'D', 1000003, 456.78, TO_DATE('2019-05-15', 'YYYY-MM-DD'), '09:10' , 104, 456.78, NULL);

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (13, 'W', 1000003, 500.00, TO_DATE('2019-05-18', 'YYYY-MM-DD'),  '14:00' , 104, -43.22, NULL);

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (14, 'D', 1000003, 100.00, TO_DATE('2019-05-20', 'YYYY-MM-DD'),  '13:00', 104, 56.78, NULL);

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (15, 'P', 1000003, 65.78, TO_DATE('2019-05-20', 'YYYY-MM-DD'),  '14:50' , 304, -9.00, NULL);

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (16, 'B', 1000002, 100.00, TO_DATE('2019-05-21', 'YYYY-MM-DD'),  '09:00' , 301, 443.22, NULL);

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (17, 'P', 1000002, 200.00, TO_DATE('2019-05-21', 'YYYY-MM-DD'),  '10:00' , 302, 243.22, NULL);

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (18, 'R', 1000002, 50.00, TO_DATE('2019-05-26', 'YYYY-MM-DD'),  '12:34' , 301, 293.22, NULL);

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (20, 'D', 1000004, 2000.00, TO_DATE('2019-06-01', 'YYYY-MM-DD'),  '13:00' , 101, 2000.00, NULL);

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (21, 'D', 1000005, 2000.00, TO_DATE('2019-06-01', 'YYYY-MM-DD'),  '13:00' , 101, 2000.00, NULL);

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (22, 'D', 1000005, 2000.00, TO_DATE('2019-06-01', 'YYYY-MM-DD'),  '14:00' , 102, 4000.00, NULL);

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (23, 'B', 1000005, 3456.78, TO_DATE('2019-06-10', 'YYYY-MM-DD'),  '12:00' , 301, 543.22, NULL);

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (24, 'B', 1000005, 432.10, TO_DATE('2019-06-15', 'YYYY-MM-DD'),  '14:30' , 302, 111.12, NULL);

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (25, 'B', 1000005, 100.00, TO_DATE('2019-06-20', 'YYYY-MM-DD'),  '15:55' , 303, 11.12, NULL);

INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr, Balance, Notes)
VALUES (26, 'B', 1000005, 80.00, TO_DATE('2019-06-25', 'YYYY-MM-DD'),  '16:56' , 304, -68.88, NULL);

SELECT * FROM TRANSACTION;
COMMIT;

-- Insert Bank_Branch data
INSERT INTO BANK_BRANCH (BranchNbr, BranchName) VALUES (1, 'First Branch');
INSERT INTO BANK_BRANCH (BranchNbr, BranchName) VALUES (2, 'Second Branch');

SELECT * FROM BANK_BRANCH;
COMMIT;

-- Insert Merchant data
INSERT INTO MERCHANT (MerchantNbr, MerchantName) VALUES (1, 'Merchant A');
INSERT INTO MERCHANT (MerchantNbr, MerchantName) VALUES (2, 'Merchant B');

SELECT * FROM MERCHANT;
COMMIT;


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


-- Question 4
    -- Trigger to enforce the referential integrity for the Transaction Ref_Nbr

-- Creating a Trigger: Maintaining the Referential Integrity of Transaction Ref_Nbr
CREATE TRIGGER trg_Transaction_RefNbr
BEFORE INSERT OR UPDATE ON TRANSACTION
FOR EACH ROW
DECLARE
    v_count NUMBER;
    -- Check if the RefNbr for deposit and withdrawal transactions exists in the BANK_BRANCH table
BEGIN
    IF :NEW.TxTypeCode IN ('D', 'W') THEN
        SELECT COUNT(*)
        INTO v_count
        FROM BANK_BRANCH
        WHERE BranchNbr = :NEW.RefNbr;

        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20001, 'Invalid Bank Branch Reference Number.');
        END IF;
    -- Check that RefNbr for bill pay, debit purchase,
    -- and return transactions exists in the MERCHANT table
     ELSIF :NEW.TxTypeCode IN ('B', 'P', 'R') THEN
        SELECT COUNT(*)
        INTO v_count
        FROM MERCHANT
        WHERE MerchantNbr = :NEW.RefNbr;

        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20002, 'Invalid Merchant Reference Number.');
        END IF;
    END IF;
END;
/

-- test for trigger trg_Transaction_RefNbr
-- Insert valid deposit transaction
INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr)
VALUES (101, 'D', 1000001, 300.00, TO_DATE('2023-01-01', 'YYYY-MM-DD'), '09:00', 1);

-- Insert invalid deposit transaction (should fail)
INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr)
VALUES (102, 'D', 1000001, 300.00, TO_DATE('2023-01-01', 'YYYY-MM-DD'), '09:00', 99);

-- Insert valid bill payment transaction
INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr)
VALUES (103, 'B', 1000002, 150.00, TO_DATE('2023-01-03', 'YYYY-MM-DD'), '11:00', 1);

-- Insert invalid bill payment transaction (should fail)
INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr)
VALUES (104, 'B', 1000002, 150.00, TO_DATE('2023-01-03', 'YYYY-MM-DD'), '11:00', 99);

SELECT * FROM TRANSACTION;
COMMIT ;


--Trigger to update the Account balance for each new transaction entered

--Create Trigger: Update Account Balance
CREATE TRIGGER trg_Update_Account_Balance
AFTER INSERT ON TRANSACTION
FOR EACH ROW
BEGIN
    --Update account balances based on transaction type
    IF :NEW.TxTypeCode = 'D' THEN
        -- deposit transactions, increase in balance
        UPDATE ACCOUNT
        SET Balance = Balance + :NEW.Amount
        WHERE AccountNbr = :NEW.AccountNbr;
    ELSIF :NEW.TxTypeCode = 'W' THEN
        -- Withdrawal transactions to reduce balances
        UPDATE ACCOUNT
        SET Balance = Balance - :NEW.Amount
        WHERE AccountNbr = :NEW.AccountNbr;
    ELSIF :NEW.TxTypeCode IN ('B', 'P', 'R') THEN
        -- Bill payments, debit purchases and return transactions, reducing balances
        UPDATE ACCOUNT
        SET Balance = Balance - :NEW.Amount
        WHERE AccountNbr = :NEW.AccountNbr;
    END IF;
END;
/

-- test trg_Update_Account_Balance
-- Insert new deposit transaction
INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr)
VALUES (105, 'D', 1000001, 300.00, TO_DATE('2023-01-01', 'YYYY-MM-DD'), '09:00', 1);

-- Insert new withdrawal transaction
INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr)
VALUES (106, 'W', 1000001, 100.00, TO_DATE('2023-01-02', 'YYYY-MM-DD'), '10:00', 1);

-- Insert new bill payment transaction
INSERT INTO TRANSACTION (TxNbr, TxTypeCode, AccountNbr, Amount, TxDate, TxTime, RefNbr)
VALUES (107, 'B', 1000002, 150.00, TO_DATE('2023-01-03', 'YYYY-MM-DD'), '11:00', 1);

SELECT * FROM ACCOUNT WHERE AccountNbr IN (1000001, 1000002);

-- A procedure that displays a nicely formatted audit statement for a given account number

-- Creating Stored Procedures: Displaying Well-Formatted Audit Reports
CREATE PROCEDURE sp_Audit_Account (
    p_AccountNbr IN TRANSACTION.AccountNbr%TYPE
)
IS
    CURSOR cur_Transaction IS
        SELECT TxDate, TxTime, TxTypeCode, Amount, RefNbr
        FROM TRANSACTION
        WHERE AccountNbr = p_AccountNbr
        ORDER BY TxDate, TxTime;

    v_RunningBalance ACCOUNT.Balance%TYPE := 0;
BEGIN
    -- Enable DBMS_OUTPUT
    DBMS_OUTPUT.ENABLE(1000000);
    -- Initialize running balance
    SELECT NVL(Balance, 0)
    INTO v_RunningBalance
    FROM ACCOUNT
    WHERE AccountNbr = p_AccountNbr;

    -- Print Title
    DBMS_OUTPUT.PUT_LINE('Audit Report for Account: ' || p_AccountNbr);
    DBMS_OUTPUT.PUT_LINE('Date      Time        Type        Amount      RefNbr      Balance');
    DBMS_OUTPUT.PUT_LINE('----------------------------------------------------');

    -- Iterate through the transaction history and display
    FOR v_Transaction IN cur_Transaction LOOP
        v_RunningBalance := v_RunningBalance + v_Transaction.Amount;
        DBMS_OUTPUT.PUT_LINE(
            TO_CHAR(v_Transaction.TxDate, 'YYYY-MM-DD') || ' ' ||
            v_Transaction.TxTime || ' ' ||
            v_Transaction.TxTypeCode || ' ' ||
            TO_CHAR(v_Transaction.Amount, '999999.99') || ' ' ||
            v_Transaction.RefNbr || ' ' ||
            TO_CHAR(v_RunningBalance, '999999.99')
        );
    END LOOP;
END;
/

-- Call the stored procedure to display an audit report for account 1000001.
BEGIN
  sp_Audit_Account(1000001);
END;
/

