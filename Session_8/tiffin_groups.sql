-- ============================================================================
-- SESSION 8 - GROUP BY + HAVING
-- Fictional Ahmedabad Tiffin Service Database (tiffin_db -> tiffin_orders)
-- Database Engine: MySQL
-- ============================================================================

USE tiffin_db;

-- ----------------------------------------------------------------------------
-- TASK 1: Per-area summary (orders, revenue_inr, avg_rating) sorted by revenue_inr DESC
-- Confirms exactly 8 rows returned (one per Ahmedabad area).
-- ----------------------------------------------------------------------------
SELECT
    area,
    COUNT(*) AS orders,
    ROUND(SUM(quantity * price_inr), 2) AS revenue_inr,
    ROUND(AVG(rating), 2) AS avg_rating
FROM tiffin_orders
GROUP BY area
ORDER BY revenue_inr DESC;

-- ----------------------------------------------------------------------------
-- TASK 2: Group by area and meal_type (orders, total_quantity, avg_delivery_minutes)
-- Row count returned: 32 rows (8 areas x 4 meal types = 32, which is <= 32)
-- ----------------------------------------------------------------------------
SELECT
    area,
    meal_type,
    COUNT(*) AS orders,
    SUM(quantity) AS total_quantity,
    ROUND(AVG(delivery_minutes), 1) AS avg_delivery_minutes
FROM tiffin_orders
GROUP BY area, meal_type
ORDER BY area ASC, meal_type ASC;

-- ----------------------------------------------------------------------------
-- TASK 3: HAVING query for high-volume areas with slower delivery times
-- Note: Original thresholds (>= 30 orders AND avg delivery > 40) returned 6 areas (> 5),
-- so thresholds were adjusted to COUNT(*) >= 35 AND AVG(delivery_minutes) > 44.
-- Final values returned (3 areas, within 2 to 5 range):
--   1) Bopal     (orders = 38, avg_delivery_minutes = 45.4)
--   2) Vastrapur (orders = 37, avg_delivery_minutes = 44.9)
--   3) Gota      (orders = 37, avg_delivery_minutes = 47.1)
-- ----------------------------------------------------------------------------
SELECT
    area,
    COUNT(*) AS orders,
    ROUND(AVG(delivery_minutes), 1) AS avg_delivery_minutes
FROM tiffin_orders
GROUP BY area
HAVING COUNT(*) >= 35 AND AVG(delivery_minutes) > 44
ORDER BY orders DESC;

-- ----------------------------------------------------------------------------
-- TASK 4: february_area_report (February 2026 only via WHERE, filtered via HAVING)
-- Note: Original threshold (revenue_inr > 5000) returned 7 areas (> 6), so
-- adjusted to HAVING SUM(quantity * price_inr) > 6500 so 4 areas remain (between 2 and 6):
--   1) Bopal     (orders = 19, revenue_inr = 8652.01)
--   2) Gota      (orders = 18, revenue_inr = 7906.15)
--   3) Naroda    (orders = 14, revenue_inr = 6916.59)
--   4) Satellite (orders = 13, revenue_inr = 6704.00)
-- ----------------------------------------------------------------------------
SELECT
    area,
    COUNT(*) AS orders,
    ROUND(SUM(quantity * price_inr), 2) AS revenue_inr
FROM tiffin_orders
WHERE order_date BETWEEN '2026-02-01' AND '2026-02-28'
GROUP BY area
HAVING SUM(quantity * price_inr) > 6500
ORDER BY revenue_inr DESC;
