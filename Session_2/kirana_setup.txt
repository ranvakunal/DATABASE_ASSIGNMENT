-- ============================================================================
-- Session - 2: Database Setup + CREATE TABLE
-- Fictional Kirana Store: Shreeji Kirana & General Store
-- Database Engine: MySQL
-- ============================================================================

-- ----------------------------------------------------------------------------
-- TASK 4 & TASK 1: Rebuild kirana_db from scratch, create & verify database
-- ----------------------------------------------------------------------------
DROP DATABASE IF EXISTS kirana_db;
CREATE DATABASE kirana_db;
SHOW DATABASES;
USE kirana_db;

-- ----------------------------------------------------------------------------
-- TASK 2: Create the table 'products' in kirana_db
-- ----------------------------------------------------------------------------
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(60) NOT NULL,
    category VARCHAR(30),
    unit_price DECIMAL(8, 2),
    stock_qty INT,
    expiry_date DATE,
    supplier_id INT
);

-- ----------------------------------------------------------------------------
-- TASK 3: Create the table 'suppliers' in kirana_db
-- Includes two failed attempts (missing comma & misspelt data type) with
-- exact MySQL error messages commented above the working version.
-- ----------------------------------------------------------------------------

-- Failed Attempt 1 (Missing comma after supplier_name VARCHAR(60) NOT NULL):
-- CREATE TABLE suppliers (
--     supplier_id INT PRIMARY KEY,
--     supplier_name VARCHAR(60) NOT NULL
--     city VARCHAR(40),
--     credit_days INT,
--     last_delivery_date DATE
-- );
-- Exact Error Message: ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'city VARCHAR(40), credit_days INT, last_delivery_date DATE )' at line 4

-- Failed Attempt 2 (Misspelt data type 'VARCHR(40)' on city):
-- CREATE TABLE suppliers (
--     supplier_id INT PRIMARY KEY,
--     supplier_name VARCHAR(60) NOT NULL,
--     city VARCHR(40),
--     credit_days INT,
--     last_delivery_date DATE
-- );
-- Exact Error Message: ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'VARCHR(40), credit_days INT, last_delivery_date DATE )' at line 4

-- Working Version:
CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(60) NOT NULL,
    city VARCHAR(40),
    credit_days INT,
    last_delivery_date DATE
);

-- ----------------------------------------------------------------------------
-- TASK 4 (Verification): List all tables and inspect structure of 'products'
-- ----------------------------------------------------------------------------
SHOW TABLES;
DESCRIBE products;
