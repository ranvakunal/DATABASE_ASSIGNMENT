-- ============================================================================
-- SESSION 7 - Aggregate Functions
-- Tiffin Service Database (tiffin_db -> tiffin_orders)
-- Database Engine: MySQL
-- ============================================================================

CREATE DATABASE IF NOT EXISTS tiffin_db;
USE tiffin_db;

DROP TABLE IF EXISTS tiffin_orders;

CREATE TABLE tiffin_orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(60) NOT NULL,
    area VARCHAR(40),
    meal_type VARCHAR(30),
    quantity INT,
    price_inr DECIMAL(8, 2),
    delivery_minutes INT,
    rating INT,
    order_date DATE
);

INSERT INTO tiffin_orders (order_id, customer_name, area, meal_type, quantity, price_inr, delivery_minutes, rating, order_date)
VALUES
    (101, 'Aarav Patel',       'Navrangpura', 'Veg Thali',    1, 140.00, 28, 5,    '2026-02-02'),
    (102, 'Diya Shah',         'Navrangpura', 'Jain Thali',   2, 150.00, 22, 5,    '2026-02-05'),
    (103, 'Rohan Mehta',       'Satellite',   'Deluxe Thali', 1, 220.00, 65, 4,    '2026-02-08'),
    (104, 'Ananya Desai',      'Satellite',   'Veg Thali',    2, 135.00, 25, 5,    '2026-02-10'),
    (105, 'Kabir Joshi',       'Bopal',       'Mini Thali',    1,  95.00, 72, 3,    '2026-02-12'),
    (106, 'Meera Nair',        'Bopal',       'Jain Thali',   1, 160.00, 32, 5,    '2026-02-14'),
    (107, 'Vikram Rathod',     'Maninagar',   'Veg Thali',    3, 130.00, 19, 5,    '2026-02-16'),
    (108, 'Sneha Kulkarni',    'Maninagar',   'Mini Thali',    1,  90.00, 24, 4,    '2026-02-18'),
    (109, 'Devansh Trivedi',   'Vastrapur',   'Jain Thali',   2, 155.00, 30, 5,    '2026-02-20'),
    (110, 'Pooja Verma',       'Vastrapur',   'Deluxe Thali', 1, 240.00, 68, 5,    '2026-02-22'),
    (111, 'Karan Malhotra',    'Navrangpura', 'Jain Thali',   1, 165.00, 29, 4,    '2026-02-25'),
    (112, 'Neha Gupta',        'Satellite',   'Jain Thali',   2, 150.00, 27, NULL, '2026-02-28'),
    (113, 'Siddharth Jain',    'Bopal',       'Veg Thali',    1, 145.00, 38, 4,    '2026-03-03'),
    (114, 'Riya Sharma',       'Maninagar',   'Deluxe Thali', 2, 220.00, 26, 5,    '2026-03-06'),
    (115, 'Harshil Bhatt',     'Vastrapur',   'Mini Thali',   1, 100.00, 18, 5,    '2026-03-09'),
    (116, 'Tanvi Parekh',      'Navrangpura', 'Mini Thali',    1,  95.00, 20, NULL, '2026-03-12'),
    (117, 'Arjun Chauhan',     'Satellite',   'Deluxe Thali', 2, 260.00, 34, 5,    '2026-03-15'),
    (118, 'Kavya Iyer',        'Bopal',       'Jain Thali',   1, 165.00, 31, 4,    '2026-03-18'),
    (119, 'Nikhil Pandya',     'Maninagar',   'Jain Thali',   1, 150.00, 23, 5,    '2026-03-21'),
    (120, 'Isha Agrawal',      'Vastrapur',   'Veg Thali',    2, 140.00, 25, 4,    '2026-03-24');

-- ----------------------------------------------------------------------------
-- TASK 3: Set rating = NULL where delivery_minutes > 60 (SELECT preview first)
-- ----------------------------------------------------------------------------
SELECT order_id, customer_name, delivery_minutes, rating
FROM tiffin_orders
WHERE delivery_minutes > 60;

UPDATE tiffin_orders
SET rating = NULL
WHERE order_id > 0 AND delivery_minutes > 60;

-- Query returning COUNT(*) as total_orders and COUNT(rating) as rated_orders
-- Saved counts: total_orders = 20, rated_orders = 15 (unrated_orders = 5)
SELECT
    COUNT(*) AS total_orders,
    COUNT(rating) AS rated_orders
FROM tiffin_orders;

-- ----------------------------------------------------------------------------
-- TASK 1: NULL handling query (AVG, COALESCE, unrated_orders)
-- Confirms unrated_orders (5) equals total_orders (20) - rated_orders (15) = 5
-- ----------------------------------------------------------------------------
SELECT
    ROUND(AVG(rating), 2) AS avg_rating,
    ROUND(AVG(COALESCE(rating, 0)), 2) AS avg_rating_null_as_zero,
    SUM(CASE WHEN rating IS NULL THEN 1 ELSE 0 END) AS unrated_orders
FROM tiffin_orders;

-- ----------------------------------------------------------------------------
-- TASK 2: Business report for Jain meals ordered in February 2026 (no GROUP BY)
-- Uses WHERE with BETWEEN and aggregate functions with clear aliases
-- ----------------------------------------------------------------------------
SELECT
    COUNT(*) AS total_orders,
    ROUND(SUM(quantity * price_inr), 2) AS revenue_inr,
    ROUND(AVG(rating), 2) AS avg_rating,
    MAX(delivery_minutes) AS slowest_delivery_min
FROM tiffin_orders
WHERE meal_type LIKE '%Jain%'
  AND order_date BETWEEN '2026-02-01' AND '2026-02-28';

-- ----------------------------------------------------------------------------
-- TASK 4: Overall KPI query across all orders
-- Single result row saved as comment:
-- revenue_inr = 4575.00, avg_price_inr = 155.25, fastest_min = 18, slowest_min = 72
-- ----------------------------------------------------------------------------
SELECT
    ROUND(SUM(quantity * price_inr), 2) AS revenue_inr,
    ROUND(AVG(price_inr), 2) AS avg_price_inr,
    MIN(delivery_minutes) AS fastest_min,
    MAX(delivery_minutes) AS slowest_min
FROM tiffin_orders;
