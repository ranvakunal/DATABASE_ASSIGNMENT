-- ============================================================================
-- SESSION 4 - SELECT Statement Basics
-- Fictional Kirana Store: Shreeji Kirana & General Store (kirana_db)
-- Database Engine: MySQL
-- ============================================================================

USE kirana_db;

-- ----------------------------------------------------------------------------
-- TASK 4 (Base Queries on the 21-row 'products' table):
--   1) Return all columns
--   2) Return only product_name, category, and unit_price
--   * Row count and column count returned by each written as a comment above it
-- ----------------------------------------------------------------------------

-- Query 4A Result: Returned 21 rows and 7 columns (product_id, product_name, category, unit_price, stock_qty, expiry_date, supplier_id)
SELECT * FROM products;

-- Query 4B Result: Returned 21 rows and 3 columns (product_name, category, unit_price)
SELECT product_name, category, unit_price FROM products;

-- ----------------------------------------------------------------------------
-- TASK 1: Two DISTINCT queries (No GROUP BY or aggregate functions)
--   1) Unique categories in 'products'
--   2) Unique (category, supplier_id) pairs in 'products'
-- ----------------------------------------------------------------------------

-- Query 1A Result: Returned 8 rows (Oils, Grains, Pulses, Dairy, Spices, Snacks, Beverages, Household)
SELECT DISTINCT category FROM products;

-- Query 1B Result: Returned 10 rows (unique category + supplier_id combinations)
SELECT DISTINCT category, supplier_id FROM products;

-- ----------------------------------------------------------------------------
-- TASK 2: Stock-value query with single-word underscore aliases & LIMIT 5
--   * Constraints: No WHERE, ORDER BY, or aggregate functions
-- ----------------------------------------------------------------------------
SELECT
    product_name AS item,
    unit_price AS price_inr,
    unit_price * stock_qty AS stock_value_inr
FROM products
LIMIT 5;

-- Pasted 5 result rows from Query 2:
-- +----------------------------------+-----------+-----------------+
-- | item                             | price_inr | stock_value_inr |
-- +----------------------------------+-----------+-----------------+
-- | Fortune Sunlite Sunflower Oil 1L |    156.60 |        12528.00 |
-- | Saffola Gold Blended Oil 1L      |    199.80 |         8991.00 |
-- | Engine Mustard Oil 1L            |    172.80 |        17280.00 |
-- | Gulab Groundnut Oil 1L           |    210.60 |        12636.00 |
-- | India Gate Basmati Rice 1kg      |    125.00 |        15000.00 |
-- +----------------------------------+-----------+-----------------+

-- ----------------------------------------------------------------------------
-- TASK 3: Common Mistakes Section
--   * Three broken SELECT statements on 'products' commented out with exact
--     MySQL error messages, followed by the fixed working query under each.
-- ----------------------------------------------------------------------------

-- Common Mistake 1: Misspelt column name ('prodct_name' instead of 'product_name')
-- Broken Query:
-- SELECT prodct_name, unit_price FROM products LIMIT 5;
-- Exact Error Message:
-- ERROR 1054 (42S22): Unknown column 'prodct_name' in 'field list'
-- Fixed Working Query:
SELECT product_name, unit_price FROM products LIMIT 5;

-- Common Mistake 2: Missing comma between two columns ('product_name' and 'category')
-- Broken Query:
-- SELECT product_name category, unit_price FROM products LIMIT 5;
-- (Note: Without a comma, SQL treats 'category' as an alias for 'product_name', returning only 2 columns instead of 3, or throws ERROR 1064 if followed by an expression/keyword.)
-- Example with missing comma before expression:
-- SELECT product_name unit_price * stock_qty FROM products LIMIT 5;
-- Exact Error Message:
-- ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near '* stock_qty FROM products LIMIT 5' at line 1
-- Fixed Working Query:
SELECT product_name, category, unit_price FROM products LIMIT 5;

-- Common Mistake 3: Missing FROM keyword before table name 'products'
-- Broken Query:
-- SELECT product_name, category, unit_price products LIMIT 5;
-- Exact Error Message:
-- ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'LIMIT 5' at line 1
-- Fixed Working Query:
SELECT product_name, category, unit_price FROM products LIMIT 5;
