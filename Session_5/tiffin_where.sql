-- ============================================================================
-- SESSION 5 - WHERE Clause + LIKE
-- Fictional Ahmedabad Tiffin Service Database (tiffin_db -> tiffin_orders)
-- Database Engine: MySQL
-- ============================================================================

USE tiffin_db;

-- ----------------------------------------------------------------------------
-- TASK 3: Three WHERE queries on 'tiffin_orders'
--   * Brackets around OR condition and '<>' for not equal
-- ----------------------------------------------------------------------------

-- Query 3A: Orders with delivery_minutes above 45
-- Row count returned: 130 rows
SELECT order_id, customer_name, area, meal_type, delivery_minutes
FROM tiffin_orders
WHERE delivery_minutes > 45;

-- Query 3B: Jain meals priced at 100 or less
-- Row count returned: 15 rows
SELECT order_id, customer_name, area, meal_type, price_inr
FROM tiffin_orders
WHERE meal_type = 'Jain' AND price_inr <= 100;

-- Query 3C: Orders from Bopal or Satellite that are not Veg
-- Row count returned: 65 rows
SELECT order_id, customer_name, area, meal_type, price_inr
FROM tiffin_orders
WHERE (area = 'Bopal' OR area = 'Satellite') AND meal_type <> 'Veg';

-- ----------------------------------------------------------------------------
-- TASK 4: BETWEEN and IN queries on 'tiffin_orders'
-- ----------------------------------------------------------------------------

-- Query 4A: Orders dated between 2026-02-01 and 2026-02-14 with price_inr between 100 and 180
-- Row count returned: 20 rows
SELECT order_id, customer_name, order_date, price_inr
FROM tiffin_orders
WHERE order_date BETWEEN '2026-02-01' AND '2026-02-14'
  AND price_inr BETWEEN 100 AND 180;

-- Query 4B: Orders from Bopal, Gota, or Naroda with meal_type Jain or Diet
-- Row count returned: 55 rows
SELECT order_id, customer_name, area, meal_type, price_inr
FROM tiffin_orders
WHERE area IN ('Bopal', 'Gota', 'Naroda')
  AND meal_type IN ('Jain', 'Diet');

-- ----------------------------------------------------------------------------
-- TASK 1: Three LIKE queries on customer_name (% wildcard only, capital first letter)
-- Verification: Third count (14) <= first count (93) and <= second count (46)
-- ----------------------------------------------------------------------------

-- Query 1A: Customer names starting with M
-- Row count returned: 93 rows
SELECT order_id, customer_name, area, meal_type, price_inr
FROM tiffin_orders
WHERE customer_name LIKE 'M%';

-- Query 1B: Customer names ending with Shah
-- Row count returned: 46 rows
SELECT order_id, customer_name, area, meal_type, price_inr
FROM tiffin_orders
WHERE customer_name LIKE '%Shah';

-- Query 1C: Customer names starting with M and ending with Shah
-- Row count returned: 14 rows
SELECT order_id, customer_name, area, meal_type, price_inr
FROM tiffin_orders
WHERE customer_name LIKE 'M%Shah';
