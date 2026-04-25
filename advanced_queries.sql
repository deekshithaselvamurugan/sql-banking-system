-- ==============================
-- ADVANCED SQL - BANKING SYSTEM
-- ==============================

-- Create Tables
CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE Account (
    account_id INT PRIMARY KEY,
    customer_id INT,
    balance DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE Transactions (
    txn_id INT PRIMARY KEY,
    account_id INT,
    amount DECIMAL(10,2),
    txn_type VARCHAR(10),
    txn_date DATE,
    FOREIGN KEY (account_id) REFERENCES Account(account_id)
);

-- Insert Data
INSERT INTO Customer VALUES
(1, 'John', 'Chennai'),
(2, 'Alice', 'Bangalore'),
(3, 'Bob', 'Chennai');

INSERT INTO Account VALUES
(101, 1, 5000),
(102, 2, 10000),
(103, 3, 7000);

INSERT INTO Transactions VALUES
(1, 101, 2000, 'credit', '2024-01-01'),
(2, 101, 1000, 'debit', '2024-01-05'),
(3, 102, 5000, 'credit', '2024-01-02'),
(4, 103, 3000, 'debit', '2024-01-03'),
(5, 103, 2000, 'credit', '2024-01-06');

-- ==============================
-- ADVANCED QUERIES
-- ==============================

-- 1. GROUP BY + HAVING
SELECT c.name, SUM(a.balance) AS total_balance
FROM Customer c
JOIN Account a ON c.customer_id = a.customer_id
GROUP BY c.name
HAVING SUM(a.balance) > 6000;

-- 2. SUBQUERY
SELECT name
FROM Customer
WHERE customer_id IN (
    SELECT customer_id
    FROM Account
    WHERE balance > (SELECT AVG(balance) FROM Account)
);

-- 3. WINDOW FUNCTION (RANK)
SELECT c.name, a.balance,
RANK() OVER (ORDER BY a.balance DESC) AS rank_position
FROM Customer c
JOIN Account a ON c.customer_id = a.customer_id;

-- 4. CASE STATEMENT
SELECT account_id, balance,
CASE
    WHEN balance >= 10000 THEN 'High Value'
    WHEN balance >= 5000 THEN 'Medium Value'
    ELSE 'Low Value'
END AS category
FROM Account;

-- 5. MULTIPLE JOIN
SELECT c.name, t.txn_type, SUM(t.amount) AS total_amount
FROM Customer c
JOIN Account a ON c.customer_id = a.customer_id
JOIN Transactions t ON a.account_id = t.account_id
GROUP BY c.name, t.txn_type;

-- 6. EXISTS
SELECT name
FROM Customer c
WHERE EXISTS (
    SELECT 1
    FROM Account a
    JOIN Transactions t ON a.account_id = t.account_id
    WHERE a.customer_id = c.customer_id
);

-- 7. VIEW
CREATE VIEW Customer_Balance AS
SELECT c.name, a.balance
FROM Customer c
JOIN Account a ON c.customer_id = a.customer_id;

-- 8. STORED PROCEDURE
DELIMITER //
CREATE PROCEDURE GetHighBalanceCustomers()
BEGIN
    SELECT c.name, a.balance
    FROM Customer c
    JOIN Account a ON c.customer_id = a.customer_id
    WHERE a.balance > 6000;
END //
DELIMITER ;

-- 9. TRIGGER
DELIMITER //
CREATE TRIGGER update_balance_after_transaction
AFTER INSERT ON Transactions
FOR EACH ROW
BEGIN
    IF NEW.txn_type = 'credit' THEN
        UPDATE Account
        SET balance = balance + NEW.amount
        WHERE account_id = NEW.account_id;
    ELSE
        UPDATE Account
        SET balance = balance - NEW.amount
        WHERE account_id = NEW.account_id;
    END IF;
END //
DELIMITER ;

-- 10. INDEX
CREATE INDEX idx_customer_city ON Customer(city);
