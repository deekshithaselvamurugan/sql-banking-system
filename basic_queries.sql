-- ==============================
-- BASIC SQL - BANKING SYSTEM
-- ==============================

-- Create Customer Table
CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

-- Create Account Table
CREATE TABLE Account (
    account_id INT PRIMARY KEY,
    customer_id INT,
    balance DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

-- Insert Data into Customer
INSERT INTO Customer VALUES (1, 'John', 'Chennai');
INSERT INTO Customer VALUES (2, 'Alice', 'Bangalore');
INSERT INTO Customer VALUES (3, 'Bob', 'Hyderabad');

-- Insert Data into Account
INSERT INTO Account VALUES (101, 1, 5000);
INSERT INTO Account VALUES (102, 2, 10000);
INSERT INTO Account VALUES (103, 3, 7000);

-- ==============================
-- BASIC QUERIES
-- ==============================

-- 1. Select all customers
SELECT * FROM Customer;

-- 2. Select specific columns
SELECT name, city FROM Customer;

-- 3. WHERE condition
SELECT * FROM Account WHERE balance > 6000;

-- 4. UPDATE query
UPDATE Account
SET balance = 8000
WHERE account_id = 101;

-- 5. DELETE query
DELETE FROM Customer
WHERE customer_id = 3;

-- 6. INSERT new record
INSERT INTO Customer VALUES (4, 'David', 'Mumbai');

-- 7. ORDER BY
SELECT * FROM Account ORDER BY balance DESC;

-- 8. LIMIT (Top 2 highest balances)
SELECT * FROM Account ORDER BY balance DESC LIMIT 2;

-- 9. COUNT function
SELECT COUNT(*) AS total_customers FROM Customer;

-- 10. SUM function
SELECT SUM(balance) AS total_balance FROM Account;
