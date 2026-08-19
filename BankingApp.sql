





CREATE TABLE Branches (
    branchID INT PRIMARY KEY,
    branchName VARCHAR(150),
    location TEXT,
    isActive BOOLEAN
);

CREATE TABLE Accounts (
    accountID INT PRIMARY KEY,
    accountType VARCHAR(100),
    branchID INT,
    balance NUMERIC(12,2),
    interestRate NUMERIC(5,2),
    accountDescription TEXT,
    openDate DATE,
    minimumBalance NUMERIC(12,2),
    isActive BOOLEAN,
    FOREIGN KEY (branchID) REFERENCES Branches(branchID)
);

CREATE TABLE Customers (
    customerID INT PRIMARY KEY,
    firstName VARCHAR(100),
    lastName VARCHAR(100),
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(20),
    dateOfBirth DATE,
    registrationDate DATE,
    isActive BOOLEAN
);

CREATE TABLE Transactions (
    transactionID INT PRIMARY KEY,
    accountID INT,
    transactionDate DATE,
    amount NUMERIC(12,2),
    transactionType VARCHAR(50),
    recipient VARCHAR(100),
    paymentMethod VARCHAR(100),
    FOREIGN KEY (accountID) REFERENCES Accounts(accountID)
);

CREATE TABLE AccountHolders (
    accountID INT,
    customerID INT,
    accountRole VARCHAR(50),
    joinDate DATE,
    depositAmount NUMERIC(12,2),
    PRIMARY KEY (accountID, customerID),
    FOREIGN KEY (accountID) REFERENCES Accounts(accountID),
    FOREIGN KEY (customerID) REFERENCES Customers(customerID)
);

CREATE TABLE AccountReviews (
    reviewID INT PRIMARY KEY,
    customerID INT,
    accountID INT,
    rating INT CHECK (rating >= 1 AND rating <= 5),
    reviewText TEXT,
    reviewDate DATE,
    isVerified BOOLEAN,
    FOREIGN KEY (customerID) REFERENCES Customers(customerID),
    FOREIGN KEY (accountID) REFERENCES Accounts(accountID)
);

SELECT * FROM Branches;

SELECT * FROM Accounts;

SELECT * FROM Customers;

SELECT * FROM Transactions;

SELECT * FROM AccountHolders;

SELECT * FROM AccountReviews;

-- 1) all recrod from branches table

select *
from Branches;

-- 2) fetch only the account types and balances of all accounts

select accountType, balance
from Accounts;

-- 3) find all active customers

select *
from Customers
where isActive = TRUE;

-- 4) list all transactions with withdrawl type

select * 
from Transactions
where transactionType = 'Withdrawal';

-- 5) get the total number of accounts in the bank

select count(*)
from Accounts;

-- 6) get the avg balance of all accounts

select avg(balance)
from Accounts;

-- 7) find the account with the highest balance

select * 
from accounts
where balance = (select max(balance) from accounts)

-- 8) find the number of accounts in each branch 

select branchID, count(accountID)
from Accounts
group by branchID;

-- 9) list the accoutns held by each customer

SELECT c.customerID, c.firstName, c.lastName, ah.accountID
FROM Customers c
JOIN AccountHolders ah
ON c.customerID = ah.customerID;


INSERT INTO Branches (branchID, branchName, location, isActive) VALUES
(1, 'Downtown Branch', '123 Main Street, Jacksonville, FL 32202', TRUE),
(2, 'Northside Branch', '456 North Avenue, Jacksonville, FL 32206', TRUE),
(3, 'Beachside Branch', '789 Beach Boulevard, Jacksonville Beach, FL 32250', TRUE),
(4, 'Westside Branch', '321 West Road, Jacksonville, FL 32210', TRUE),
(5, 'Southside Branch', '654 South Street, Jacksonville, FL 32216', FALSE);

INSERT INTO Accounts (accountID, accountType, branchID, balance, interestRate, accountDescription, openDate, minimumBalance, isActive) VALUES
(1001, 'Checking', 1, 2500.00, 0.10, 'Standard checking account with no monthly fees', '2022-01-15', 100.00, TRUE),
(1002, 'Savings', 1, 15000.00, 2.50, 'High-yield savings account', '2022-02-20', 500.00, TRUE),
(1003, 'Business', 2, 50000.00, 1.75, 'Business checking account with transaction limits', '2021-11-10', 1000.00, TRUE),
(1004, 'Checking', 3, 3200.00, 0.10, 'Standard checking account', '2023-03-05', 100.00, TRUE),
(1005, 'Savings', 2, 8500.00, 2.50, 'Regular savings account', '2023-01-12', 500.00, TRUE),
(1006, 'Checking', 1, 1200.00, 0.10, 'Student checking account', '2023-06-18', 50.00, TRUE),
(1007, 'Savings', 3, 25000.00, 3.00, 'Premium savings account', '2022-05-22', 1000.00, TRUE),
(1008, 'Business', 4, 75000.00, 1.50, 'Corporate business account', '2021-08-30', 2000.00, TRUE),
(1009, 'Checking', 2, 450.00, 0.10, 'Basic checking account', '2023-09-14', 100.00, TRUE),
(1010, 'Savings', 4, 12000.00, 2.25, 'Standard savings account', '2022-12-01', 500.00, TRUE),
(1011, 'Checking', 3, 5600.00, 0.10, 'Premium checking account', '2023-02-28', 500.00, TRUE),
(1012, 'Business', 1, 32000.00, 1.75, 'Small business account', '2022-07-19', 1000.00, TRUE),
(1013, 'Savings', 2, 6800.00, 2.50, 'Family savings account', '2023-04-10', 500.00, TRUE),
(1014, 'Checking', 4, 2100.00, 0.10, 'Standard checking account', '2023-08-25', 100.00, TRUE),
(1015, 'Savings', 1, 18500.00, 2.75, 'High-interest savings account', '2022-10-05', 1000.00, TRUE);

INSERT INTO Customers (customerID, firstName, lastName, email, phone, dateOfBirth, registrationDate, isActive) VALUES
(5001, 'John', 'Smith', 'john.smith@email.com', '904-555-0101', '1985-03-15', '2022-01-10', TRUE),
(5002, 'Emily', 'Johnson', 'emily.johnson@email.com', '904-555-0102', '1990-07-22', '2022-02-15', TRUE),
(5003, 'Michael', 'Williams', 'michael.williams@email.com', '904-555-0103', '1978-11-30', '2021-11-05', TRUE),
(5004, 'Sarah', 'Brown', 'sarah.brown@email.com', '904-555-0104', '1992-05-18', '2023-03-01', TRUE),
(5005, 'David', 'Jones', 'david.jones@email.com', '904-555-0105', '1988-09-12', '2023-01-08', TRUE),
(5006, 'Jessica', 'Garcia', 'jessica.garcia@email.com', '904-555-0106', '1995-12-25', '2023-06-15', TRUE),
(5007, 'Robert', 'Martinez', 'robert.martinez@email.com', '904-555-0107', '1982-04-08', '2022-05-20', TRUE),
(5008, 'Lisa', 'Anderson', 'lisa.anderson@email.com', '904-555-0108', '1975-08-14', '2021-08-25', TRUE),
(5009, 'James', 'Taylor', 'james.taylor@email.com', '904-555-0109', '1998-01-30', '2023-09-10', TRUE),
(5010, 'Maria', 'Thomas', 'maria.thomas@email.com', '904-555-0110', '1987-06-20', '2022-11-28', TRUE),
(5011, 'William', 'Moore', 'william.moore@email.com', '904-555-0111', '1991-10-05', '2023-02-22', TRUE),
(5012, 'Jennifer', 'Jackson', 'jennifer.jackson@email.com', '904-555-0112', '1984-03-17', '2022-07-15', TRUE),
(5013, 'Christopher', 'White', 'christopher.white@email.com', '904-555-0113', '1993-11-28', '2023-04-05', TRUE),
(5014, 'Amanda', 'Harris', 'amanda.harris@email.com', '904-555-0114', '1989-02-14', '2023-08-20', TRUE),
(5015, 'Daniel', 'Martin', 'daniel.martin@email.com', '904-555-0115', '1980-07-09', '2022-10-01', TRUE);

INSERT INTO Transactions (transactionID, accountID, transactionDate, amount, transactionType, recipient, paymentMethod) VALUES
(9001, 1001, '2024-01-05', 1500.00, 'Deposit', 'Self', 'Branch'),
(9002, 1001, '2024-01-10', -250.00, 'Withdrawal', 'Self', 'ATM'),
(9003, 1002, '2024-01-15', 5000.00, 'Deposit', 'Self', 'Online'),
(9004, 1003, '2024-01-18', -2500.00, 'Payment', 'ABC Supplies Inc', 'Wire Transfer'),
(9005, 1004, '2024-01-20', 800.00, 'Deposit', 'Self', 'ATM'),
(9006, 1001, '2024-01-22', -500.00, 'Transfer', 'Account 1002', 'Online'),
(9007, 1002, '2024-01-22', 500.00, 'Transfer', 'From Account 1001', 'Online'),
(9008, 1005, '2024-01-25', 2000.00, 'Deposit', 'Self', 'Branch'),
(9009, 1006, '2024-01-28', -150.00, 'Withdrawal', 'Self', 'ATM'),
(9010, 1007, '2024-02-01', 10000.00, 'Deposit', 'Self', 'Wire Transfer'),
(9011, 1008, '2024-02-03', -15000.00, 'Payment', 'XYZ Corporation', 'Online'),
(9012, 1004, '2024-02-05', -300.00, 'Withdrawal', 'Self', 'Branch'),
(9013, 1009, '2024-02-08', 500.00, 'Deposit', 'Self', 'ATM'),
(9014, 1010, '2024-02-10', 3000.00, 'Deposit', 'Self', 'Online'),
(9015, 1011, '2024-02-12', -1200.00, 'Payment', 'City Utilities', 'Online'),
(9016, 1003, '2024-02-15', 8000.00, 'Deposit', 'Client Payment', 'Wire Transfer'),
(9017, 1012, '2024-02-18', -5000.00, 'Transfer', 'Account 1013', 'Online'),
(9018, 1013, '2024-02-18', 5000.00, 'Transfer', 'From Account 1012', 'Online'),
(9019, 1002, '2024-02-20', -1000.00, 'Withdrawal', 'Self', 'Branch'),
(9020, 1014, '2024-02-22', 1500.00, 'Deposit', 'Self', 'ATM'),
(9021, 1015, '2024-02-25', 7500.00, 'Deposit', 'Self', 'Online'),
(9022, 1001, '2024-02-28', -180.00, 'Payment', 'Electric Company', 'Online'),
(9023, 1006, '2024-03-01', 400.00, 'Deposit', 'Self', 'Branch'),
(9024, 1007, '2024-03-05', -2000.00, 'Withdrawal', 'Self', 'Branch'),
(9025, 1011, '2024-03-08', 2500.00, 'Deposit', 'Self', 'Online'),
(9026, 1004, '2024-03-10', -450.00, 'Transfer', 'Account 1005', 'Online'),
(9027, 1005, '2024-03-10', 450.00, 'Transfer', 'From Account 1004', 'Online'),
(9028, 1008, '2024-03-12', 25000.00, 'Deposit', 'Business Revenue', 'Wire Transfer'),
(9029, 1014, '2024-03-15', -800.00, 'Payment', 'Insurance Premium', 'Online'),
(9030, 1010, '2024-03-18', -500.00, 'Withdrawal', 'Self', 'ATM');

INSERT INTO AccountHolders (accountID, customerID, accountRole, joinDate, depositAmount) VALUES
(1001, 5001, 'Primary', '2022-01-15', 1000.00),
(1002, 5001, 'Primary', '2022-02-20', 10000.00),
(1003, 5003, 'Primary', '2021-11-10', 45000.00),
(1004, 5004, 'Primary', '2023-03-05', 2500.00),
(1005, 5005, 'Primary', '2023-01-12', 6000.00),
(1006, 5006, 'Primary', '2023-06-18', 1000.00),
(1007, 5007, 'Primary', '2022-05-22', 20000.00),
(1008, 5008, 'Primary', '2021-08-30', 50000.00),
(1009, 5009, 'Primary', '2023-09-14', 500.00),
(1010, 5010, 'Primary', '2022-12-01', 9000.00),
(1011, 5011, 'Primary', '2023-02-28', 5000.00),
(1012, 5012, 'Primary', '2022-07-19', 25000.00),
(1013, 5013, 'Primary', '2023-04-10', 5000.00),
(1014, 5014, 'Primary', '2023-08-25', 2000.00),
(1015, 5015, 'Primary', '2022-10-05', 15000.00),
(1002, 5002, 'Joint', '2022-03-01', 5000.00),
(1007, 5002, 'Joint', '2022-06-15', 5000.00),
(1012, 5003, 'Authorized User', '2022-08-01', 0.00),
(1004, 5005, 'Joint', '2023-04-20', 1000.00),
(1011, 5010, 'Joint', '2023-03-15', 1000.00);

INSERT INTO AccountReviews (reviewID, customerID, accountID, rating, reviewText, reviewDate, isVerified) VALUES
(7001, 5001, 1001, 5, 'Excellent checking account with no hidden fees. Very satisfied with the service.', '2024-02-01', TRUE),
(7002, 5002, 1002, 4, 'Good interest rates on savings. The online banking could be improved.', '2024-02-05', TRUE),
(7003, 5003, 1003, 5, 'Perfect for my business needs. Transaction limits are reasonable and fees are low.', '2024-02-10', TRUE),
(7004, 5004, 1004, 5, 'Great customer service at the Beachside branch. Quick account setup.', '2024-03-08', TRUE),
(7005, 5005, 1005, 3, 'Average savings account. Interest rates could be better.', '2024-02-15', TRUE),
(7006, 5006, 1006, 5, 'Perfect student account! No maintenance fees and easy to use mobile app.', '2024-07-20', TRUE),
(7007, 5007, 1007, 4, 'High interest rates are great, but minimum balance requirement is steep.', '2024-06-10', TRUE),
(7008, 5008, 1008, 5, 'Excellent business banking experience. Wire transfers are fast and reliable.', '2024-03-15', TRUE),
(7009, 5009, 1009, 2, 'Had some issues with ATM withdrawals. Customer service was slow to respond.', '2024-10-01', FALSE),
(7010, 5010, 1010, 4, 'Solid savings account with decent rates. Branch staff is very helpful.', '2024-01-20', TRUE),
(7011, 5011, 1011, 5, 'Love the premium checking features. Free checks and overdraft protection.', '2024-03-25', TRUE),
(7012, 5001, 1002, 5, 'Best savings account I have had. Interest compounds monthly.', '2024-03-01', TRUE),
(7013, 5013, 1013, 4, 'Good family savings option. Easy to track goals.', '2024-05-15', TRUE),
(7014, 5014, 1014, 3, 'Standard checking account. Nothing special but gets the job done.', '2024-09-10', TRUE),
(7015, 5015, 1015, 5, 'Fantastic high-interest savings! Rates beat all competitors.', '2024-11-05', TRUE);


-- ASSIGNMENT 3

-- Task 1

ALTER TABLE AccountHolders
ADD CONSTRAINT accountFK
FOREIGN KEY (accountID)
REFERENCES Accounts(accountID)
ON DELETE CASCADE;

ALTER TABLE AccountHolders
ADD CONSTRAINT customerFK
FOREIGN KEY (customerID)
REFERENCES Customers(customerID);

-- 

ALTER TABLE Accounts
ADD CONSTRAINT balanceGreater
CHECK (balance >= minimumBalance);

-- 

ALTER TABLE Accounts
ADD CONSTRAINT interestIsPositive
CHECK (interestRate >= 0);

-- 

ALTER TABLE Transactions
ADD CONSTRAINT isAmountZero
CHECK (amount <> 0);

-- 

ALTER TABLE AccountReviews
ADD CONSTRAINT rating1to5
CHECK (rating >= 1 AND rating <= 5);

--

ALTER TABLE Customers
ADD CONSTRAINT registrationIsPresent
CHECK (registrationDate <= CURRENT_DATE);

--

ALTER TABLE Customers
ADD CONSTRAINT uniqueEmail
UNIQUE (email);

--

-- Task 2

INSERT INTO Accounts (accountID, accountType, branchID, balance, interestRate, accountDescription, openDate, minimumBalance, isActive) VALUES
(9000, 'Checking', 1, 10.00, 3.00, 'Test one', '2026-04-01', 500.00, TRUE);
SELECT * FROM Accounts WHERE accountID = 9000;

--

INSERT INTO Accounts (accountID, accountType, branchID, balance, interestRate, accountDescription, openDate, minimumBalance, isActive) VALUES
(9001, 'Checking', 1, 100000.00, -1.50,'Test two', '2026-04-01', 100.00, TRUE);
SELECT * FROM Accounts WHERE accountID = 9001;

--

INSERT INTO Transactions (transactionID, accountID, transactionDate, amount, transactionType, recipient, paymentMethod) VALUES
(9031, 1008, '2026-04-01', 0,'Deposit', 'Bill', 'ATM');
SELECT * FROM Transactions WHERE transactionID = 9031;

--

INSERT INTO AccountReviews (reviewID, customerID, accountID, rating, reviewText, reviewDate, isVerified) VALUES
(7016, 5011, 1009, 7,'this should fail', '2026-04-01', TRUE);
SELECT * FROM AccountReviews WHERE reviewID = 7016;

--

INSERT INTO Customers (customerID, firstName, lastName, email, phone, dateOfBirth, registrationDate, isActive) VALUES
(5016, 'bill', 'bob', 'billbob12@email.com', '904-123-4567','2026-04-01', '2027-04-01', TRUE);
SELECT * FROM Customers WHERE customerID = 5016;

--

INSERT INTO Customers (customerID, firstName, lastName, email, phone, dateOfBirth, registrationDate, isActive) VALUES
(5017, 'johnny', 'smith', 'john.smith@email.com', '904-671-6767','2026-04-01', '2026-04-02', TRUE);
SELECT * FROM Customers WHERE customerID = 5017;

--

-- Task 3

CREATE VIEW HighValueAccountsView AS
SELECT
    a.accountID,
    a.accountType,
    b.branchName,
    a.balance,
    a.interestRate,
    COUNT(t.transactionID) AS transactionCount
FROM Accounts a
JOIN Branches b
    ON a.branchID = b.branchID
LEFT JOIN Transactions t
    ON a.accountID = t.accountID
WHERE a.balance > 10000
GROUP BY
    a.accountID,
    a.accountType,
    b.branchName,
    a.balance,
    a.interestRate;

SELECT *
FROM HighValueAccountsView
WHERE accountType = 'Savings'
ORDER BY balance DESC;

--

CREATE VIEW CustomerActivityView AS
SELECT
    c.customerID,
    c.firstName,
    c.lastName,
    c.email,
    COUNT(DISTINCT ah.accountID) AS accountCount,
    SUM(ah.depositAmount) AS totalDeposited,
    COUNT(DISTINCT ar.reviewID) AS reviewCount
FROM Customers c
LEFT JOIN AccountHolders ah
    ON c.customerID = ah.customerID
LEFT JOIN AccountReviews ar
    ON c.customerID = ar.customerID
WHERE c.customerID IN (SELECT customerID FROM AccountHolders UNION SELECT customerID FROM AccountReviews)
GROUP BY
    c.customerID,
    c.firstName,
    c.lastName,
    c.email;

SELECT *
FROM CustomerActivityView
WHERE reviewCount >= 2 OR accountCount > 1
ORDER BY accountCount DESC;

--

-- Task 4

BEGIN;

INSERT INTO Transactions (transactionID, accountID, transactionDate, amount, transactionType, recipient, paymentMethod) VALUES
(9031, 1007, CURRENT_DATE, -1000.00, 'Withdrawal', 'bill', 'Online');

INSERT INTO Transactions (transactionID, accountID, transactionDate, amount, transactionType, recipient, paymentMethod) VALUES
(9032, 1010, CURRENT_DATE, 1000.00, 'Deposit', 'jill', 'Online');

COMMIT;

--

BEGIN;

INSERT INTO Customers ( customerID, firstName, lastName, email, phone, dateOfBirth, registrationDate, isActive) VALUES
(5016, 'Alex', 'Turner', 'alex.turner@email.com', '904-555-0116','1997-04-22', CURRENT_DATE, TRUE);

INSERT INTO AccountHolders ( accountID, customerID, accountRole, joinDate, depositAmount) VALUES
(9999, 5016, 'Primary', CURRENT_DATE, 1000.00);

ROLLBACK;

SELECT *
FROM Customers
WHERE customerID = 5016;

--

BEGIN;

UPDATE Accounts
SET balance = 1500.00
WHERE accountID = 1009;

INSERT INTO Transactions ( transactionID, accountID, transactionDate, amount, transactionType, recipient, paymentMethod) VALUES
(9033, 1009, CURRENT_DATE, 1050.00, 'Deposit', 'grim', 'Branch');

COMMIT;

SELECT *
FROM Accounts
WHERE accountID = 1009;

SELECT *
FROM Transactions
WHERE transactionID = 9033;

--

-- Task 5

-- This imporves the perfromance because we do not have to do a full table scan, as we are just findign the matching email we do not have to go through every row in table
CREATE INDEX emailIndex
ON Customers(email);

-- this index imporves performance because it is a basically a double filter, we filter all the data except the account id then filter again but now the transaction date which makes the number of rows we have to check much smaller
CREATE INDEX compositeIndex
ON Transactions(accountID, transactionDate);

-- this imporves performance becuase it is yet again like 1 we are avoiding the full table scan as we quickly found account id 1002 so our search is much smaller now 
CREATE INDEX accountIDIndex
ON AccountReviews(accountID);

SELECT
    c.firstName,
    c.lastName,
    ar.rating,
    ar.reviewText,
    ar.reviewDate
FROM AccountReviews ar
JOIN Customers c
    ON ar.customerID = c.customerID
WHERE ar.accountID = 1002;

-- this imporves performace because like 2 it is kind of a double filter we find our customerid is 5001 and this narrows are serch through the rows by alot if we need to narrow it more latter we also have account id we could use to make it faster
CREATE INDEX compositeIndexAccount
ON AccountHolders(customerID, accountID);

SELECT
    ah.accountID,
    ah.accountRole,
    ah.joinDate
FROM AccountHolders ah
WHERE ah.customerID = 5001;

--

-- Task 6

-- P1

-- TransactionID -> AccountID
-- TransactionID -> CustomerNames
-- TransactionID -> TransactionAmounts
-- TransactionID -> TransactionDates
-- AccountID -> AccountType
-- AccountID -> BranchName
-- BranchName -> BranchLocation

-- P2

-- (TransactionID, AccountID, AccountType, BranchName, BranchLocation, CustomerName, TransactionAmount, TransactionDate)
-- T001, 1001, Checking, Downtown Branch, 123 Main St, Jacksonville, John Smith, 1500.00, 2024-01-05
-- T001, 1001, Checking, Downtown Branch, 123 Main St, Jacksonville, Emily Johnson, -250.00, 2024-01-10
-- T002, 1003, Business, Northside Branch, 456 North Ave, Jacksonville, Michael Williams, -2500.00, 2024-01-18
-- T003, 1007, Savings, Beachside Branch, 789 Beach Blvd, Jacksonville Beach, Robert Martinez, 10000.00, 2024-02-01
-- T003, 1007, Savings, Beachside Branch, 789 Beach Blvd, Jacksonville Beach, Emily Johnson, -2000.00, 2024-03-05

-- P3

-- canidate keys would be TransactionID and CustomerName

-- P4

-- partial dependencies

--TransactionID -> AccountID
-- TransactionID -> AccountType
-- TransactionID -> BranchName
-- TransactionID -> BranchLocation
-- TransactionID -> TransactionAmount
-- TransactionID -> TransactionDate


--(TransactionID PK, AccountID, AccountType, BranchName, BranchLocation, TransactionAmount, TransactionDate)

-- T001, 1001, Checking, Downtown Branch, 123 Main St, Jacksonville, 1500.00, 2024-01-05
-- T002, 1003, Business, Northside Branch, 456 North Ave, Jacksonville, -2500.00, 2024-01-18
-- T003, 1007, Savings, Beachside Branch, 789 Beach Blvd, Jacksonville Beach, 10000.00, 2024-02-01

-- (TransactionID PK, FK, CustomerName PK)

-- T001, John Smith
-- T001, Emily Johnson
-- T002, Michael Williams
-- T003, Robert Martinez
-- T003, Emily Johnson

-- P5

-- transitive dependencies

-- AccountID -> AccountType
-- AccountID -> BranchName
-- BranchName -> BranchLocation

-- (TransactionID PK, AccountID FK, TransactionAmount, TransactionDate)

-- T001, 1001, 1500.00, 2024-01-05
-- T002, 1003, -2500.00, 2024-01-18
-- T003, 1007, 10000.00, 2024-02-01

--(AccountID PK, AccountType, BranchName FK)

-- 1001, Checking, Downtown Branch
-- 1003, Business, Northside Branch
-- 1007, Savings, Beachside Branch

--(BranchName [PK], BranchLocation)

-- Downtown Branch, 123 Main St, Jacksonville
-- Northside Branch, 456 North Ave, Jacksonville
-- Beachside Branch, 789 Beach Blvd, Jacksonville Beach

-- (TransactionID [PK, FK], CustomerName [PK])

-- T001, John Smith
-- T001, Emily Johnson
-- T002, Michael Williams
-- T003, Robert Martinez
-- T003, Emily Johnson

-- P6 

-- Branch - one branch can have many accounts 1:M

-- BranchName PK
-- BranchLocation

-- Accounts - one account can have many transactions 1:M

-- AccountID PK
-- AccountType
-- BranchName FK  -> branch

-- Transactions - one transaction can be in many customersTransactions 1:M

-- TransactionID PK
-- AccountID FK -> accounts
-- TransactionAmount
-- TransactionDate

-- CustomersTransacitons 

-- TransactionID PK, FK -> transactions
-- CustomerName PK

