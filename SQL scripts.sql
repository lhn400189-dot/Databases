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
