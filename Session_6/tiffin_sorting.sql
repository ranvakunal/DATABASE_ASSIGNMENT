-- ============================================================================
-- SESSION 6 - ORDER BY + Sorting
-- Tiffin Service Database (tiffin_db -> tiffin_orders)
-- Database Engine: MySQL
-- ============================================================================

CREATE DATABASE IF NOT EXISTS tiffin_db;
USE tiffin_db;

-- Setup tiffin_orders with 32 rows (if not already created in Session 5)
DROP TABLE IF EXISTS tiffin_orders;

CREATE TABLE tiffin_orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(60) NOT NULL,
    area VARCHAR(40),
    meal_type VARCHAR(30),
    price_inr DECIMAL(8, 2),
    delivery_minutes INT,
    rating INT,
    order_date DATE
);

INSERT INTO tiffin_orders (order_id, customer_name, area, meal_type, price_inr, delivery_minutes, rating, order_date)
VALUES
    (101, 'Aarav Patel',       'Navrangpura', 'Veg Thali',    140.00, 28, 5, '2026-11-01'),
    (102, 'Diya Shah',         'Navrangpura', 'Jain Thali',   150.00, 22, 5, '2026-11-02'),
    (103, 'Rohan Mehta',       'Satellite',   'Deluxe Thali', 220.00, 35, 4, '2026-11-03'),
    (104, 'Ananya Desai',      'Satellite',   'Veg Thali',    135.00, 25, 5, '2026-11-04'),
    (105, 'Kabir Joshi',       'Bopal',       'Mini Thali',    95.00, 40, 3, '2026-11-05'),
    (106, 'Meera Nair',        'Bopal',       'Deluxe Thali', 240.00, 32, 5, '2026-11-06'),
    (107, 'Vikram Rathod',     'Maninagar',   'Veg Thali',    130.00, 19, 5, '2026-11-07'),
    (108, 'Sneha Kulkarni',    'Maninagar',   'Mini Thali',    90.00, 24, 4, '2026-11-08'),
    (109, 'Devansh Trivedi',   'Vastrapur',   'Deluxe Thali', 250.00, 30, 5, '2026-11-09'),
    (110, 'Pooja Verma',       'Vastrapur',   'Jain Thali',   160.00, 21, 5, '2026-11-10'),
    (111, 'Karan Malhotra',    'Navrangpura', 'Deluxe Thali', 230.00, 29, 4, '2026-11-11'),
    (112, 'Neha Gupta',        'Satellite',   'Jain Thali',   155.00, 27, 5, '2026-11-12'),
    (113, 'Siddharth Jain',    'Bopal',       'Veg Thali',    145.00, 38, 4, '2026-11-13'),
    (114, 'Riya Sharma',       'Maninagar',   'Deluxe Thali', 220.00, 26, 5, '2026-11-14'),
    (115, 'Harshil Bhatt',     'Vastrapur',   'Mini Thali',   100.00, 18, 5, '2026-11-15'),
    (116, 'Tanvi Parekh',      'Navrangpura', 'Mini Thali',    95.00, 20, 5, '2026-11-16'),
    (117, 'Arjun Chauhan',     'Satellite',   'Deluxe Thali', 260.00, 34, 5, '2026-11-17'),
    (118, 'Kavya Iyer',        'Bopal',       'Jain Thali',   165.00, 31, 4, '2026-11-18'),
    (119, 'Nikhil Pandya',     'Maninagar',   'Jain Thali',   150.00, 23, 5, '2026-11-19'),
    (120, 'Isha Agrawal',      'Vastrapur',   'Veg Thali',    140.00, 25, 4, '2026-11-20'),
    (121, 'Yashwardhan Rao',   'Navrangpura', 'Deluxe Thali', 250.00, 33, 5, '2026-11-21'),
    (122, 'Priya Menon',       'Satellite',   'Mini Thali',   105.00, 29, 3, '2026-11-22'),
    (123, 'Manav Soni',        'Bopal',       'Deluxe Thali', 240.00, 36, 5, '2026-11-23'),
    (124, 'Nandini Kapoor',    'Maninagar',   'Veg Thali',    135.00, 21, 5, '2026-11-24'),
    (125, 'Abhishek Tiwari',   'Vastrapur',   'Deluxe Thali', 270.00, 28, 5, '2026-11-25'),
    (126, 'Shruti Chatterjee', 'Navrangpura', 'Veg Thali',    145.00, 24, 4, '2026-11-26'),
    (127, 'Parthiv Modi',      'Satellite',   'Jain Thali',   160.00, 30, 5, '2026-11-27'),
    (128, 'Mitali Thakkar',    'Bopal',       'Mini Thali',    90.00, 42, 4, '2026-11-28'),
    (129, 'Omkar Deshmukh',    'Maninagar',   'Deluxe Thali', 230.00, 20, 5, '2026-11-29'),
    (130, 'Simran Kaur',       'Vastrapur',   'Jain Thali',   165.00, 22, 5, '2026-11-30'),
    (131, 'Dhruv Panchal',     'Navrangpura', 'Deluxe Thali', 260.00, 27, 5, '2026-12-01'),
    (132, 'Aishwarya Pillai',  'Satellite',   'Veg Thali',    140.00, 26, 4, '2026-12-02');

-- ----------------------------------------------------------------------------
-- TASK 1: Three sorting queries on 'tiffin_orders' showing order_id, customer_name, price_inr
--   1A) Sorted by price_inr ascending
--   1B) Sorted by price_inr descending
--   1C) Sorted by order_date descending
-- ----------------------------------------------------------------------------

-- Query 1A: price_inr ascending
SELECT order_id, customer_name, price_inr
FROM tiffin_orders
ORDER BY price_inr ASC;

-- Query 1B: price_inr descending
SELECT order_id, customer_name, price_inr
FROM tiffin_orders
ORDER BY price_inr DESC;

-- Query 1C: order_date descending
SELECT order_id, customer_name, price_inr
FROM tiffin_orders
ORDER BY order_date DESC;

-- ----------------------------------------------------------------------------
-- TASK 2: Dispatch-list query
--   * Sorts by area ASC, meal_type ASC, delivery_minutes DESC in one ORDER BY
--   * Shows area, meal_type, delivery_minutes, and order_id
--   * All rows of each area sit together cleanly (Bopal, Maninagar, Navrangpura, Satellite, Vastrapur)
-- ----------------------------------------------------------------------------
SELECT area, meal_type, delivery_minutes, order_id
FROM tiffin_orders
ORDER BY area ASC, meal_type ASC, delivery_minutes DESC;

-- ----------------------------------------------------------------------------
-- TASK 3: Three top-record queries using ORDER BY with LIMIT
--   * Lowest and highest value shown in each result recorded as a comment
-- ----------------------------------------------------------------------------

-- Query 3A: 10 most expensive orders
-- Lowest price_inr in result: 220.00 | Highest price_inr in result: 270.00
SELECT order_id, customer_name, price_inr
FROM tiffin_orders
ORDER BY price_inr DESC
LIMIT 10;

-- Query 3B: 5 fastest deliveries among orders rated 5
-- Lowest delivery_minutes in result: 18 | Highest delivery_minutes in result: 21
SELECT order_id, customer_name, delivery_minutes, rating
FROM tiffin_orders
WHERE rating = 5
ORDER BY delivery_minutes ASC
LIMIT 5;

-- Query 3C: 5 most recent orders
-- Lowest (oldest) order_date in result: 2026-11-28 | Highest (newest) order_date in result: 2026-12-02
SELECT order_id, customer_name, order_date, price_inr
FROM tiffin_orders
ORDER BY order_date DESC
LIMIT 5;

-- ----------------------------------------------------------------------------
-- TASK 4: Deterministic Leaderboard Query (10 highest-priced orders)
--   * Sort by price_inr DESC, then order_id ASC to break ties deterministically
--   * List named columns instead of *, alias price_inr AS top_price_inr
--   * Run twice -> returns identical 10 order_id values both times
-- ----------------------------------------------------------------------------
SELECT order_id, customer_name, area, meal_type, price_inr AS top_price_inr
FROM tiffin_orders
ORDER BY price_inr DESC, order_id ASC
LIMIT 10;

-- Saved 10 order_id values from deterministic leaderboard query (identical across both runs):
-- 125, 117, 131, 109, 121, 106, 123, 111, 129, 103
