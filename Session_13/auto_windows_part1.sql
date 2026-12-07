-- ============================================================================
-- SESSION 13 - Window Functions - Part 1
-- Fictional Auto-Rickshaw Trips Database (auto_db: drivers, trips)
-- Compatible with MySQL 8.0+ & PostgreSQL
-- ============================================================================

USE auto_db;

-- ----------------------------------------------------------------------------
-- TASK 2: 20 most expensive trips with overall average fare (AVG(fare_inr) OVER ())
-- and difference from average, both rounded to 2 decimal places.
-- Note: AVG(fare_inr) OVER () computes the average across all 900 trips before
-- ORDER BY and LIMIT 20 are applied.
-- ----------------------------------------------------------------------------
SELECT
    trip_id,
    distance_km,
    fare_inr,
    ROUND(AVG(fare_inr) OVER (), 2) AS avg_fare_all,
    ROUND(fare_inr - AVG(fare_inr) OVER (), 2) AS diff_from_avg
FROM trips
ORDER BY fare_inr DESC, trip_id ASC
LIMIT 20;

-- ----------------------------------------------------------------------------
-- TASK 3: 15 longest trips comparing ROW_NUMBER(), RANK(), and DENSE_RANK()
-- Comparison on tied distances (25 km):
--   * row_num assigns unique sequential numbers (1, 2, 3, ..., 15) using trip_id tie-breaker.
--   * rnk assigns 1 to all tied 25 km trips, then skips subsequent numbers.
--   * dense_rnk assigns 1 to all tied 25 km trips without leaving gaps for the next distance.
-- ----------------------------------------------------------------------------
SELECT
    trip_id,
    distance_km,
    ROW_NUMBER() OVER (ORDER BY distance_km DESC, trip_id ASC) AS row_num,
    RANK() OVER (ORDER BY distance_km DESC) AS rnk,
    DENSE_RANK() OVER (ORDER BY distance_km DESC) AS dense_rnk
FROM trips
ORDER BY distance_km DESC, trip_id ASC
LIMIT 15;

-- ----------------------------------------------------------------------------
-- TASK 4: Top 3 highest-earning drivers in each city using two CTEs
-- Confirmed row count: 12 rows (4 cities x 3 drivers)
-- ----------------------------------------------------------------------------
WITH driver_totals AS (
    SELECT
        d.driver_id,
        d.driver_name,
        d.city,
        ROUND(SUM(t.fare_inr), 2) AS total_fare
    FROM drivers AS d
    INNER JOIN trips AS t
        ON d.driver_id = t.driver_id
    GROUP BY d.driver_id, d.driver_name, d.city
),
ranked_drivers AS (
    SELECT
        city,
        driver_id,
        driver_name,
        total_fare,
        ROW_NUMBER() OVER (PARTITION BY city ORDER BY total_fare DESC, driver_id ASC) AS city_rn
    FROM driver_totals
)
SELECT
    city,
    city_rn,
    driver_id,
    driver_name,
    total_fare
FROM ranked_drivers
WHERE city_rn <= 3
ORDER BY city ASC, city_rn ASC;
