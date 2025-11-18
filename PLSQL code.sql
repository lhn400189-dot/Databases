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
