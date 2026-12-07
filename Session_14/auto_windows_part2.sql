-- ============================================================================
-- SESSION 14 - Window Functions - Part 2
-- Fictional Auto-Rickshaw Trips Database (auto_db: drivers, trips)
-- Compatible with MySQL 8.0+ & PostgreSQL
-- ============================================================================

USE auto_db;

-- ----------------------------------------------------------------------------
-- TASK 1: CTE 'daily' (90 rows) + LAG(total_fare_inr) for first 15 days
-- First day (2026-01-01) shows NULL for prev_day_fare and change_inr.
-- ----------------------------------------------------------------------------
WITH daily AS (
    SELECT
        trip_date,
        ROUND(SUM(fare_inr), 2) AS total_fare_inr
    FROM trips
    GROUP BY trip_date
)
SELECT
    trip_date,
    total_fare_inr,
    LAG(total_fare_inr) OVER (ORDER BY trip_date ASC) AS prev_day_fare,
    ROUND(total_fare_inr - LAG(total_fare_inr) OVER (ORDER BY trip_date ASC), 2) AS change_inr
FROM daily
ORDER BY trip_date ASC
LIMIT 15;

-- ----------------------------------------------------------------------------
-- TASK 2: LEAD(total_fare_inr) in a second CTE, filtering days where
-- next_day_fare is below 85% of total_fare_inr.
-- Confirmed day count returned: 18 days
-- ----------------------------------------------------------------------------
WITH daily AS (
    SELECT
        trip_date,
        ROUND(SUM(fare_inr), 2) AS total_fare_inr
    FROM trips
    GROUP BY trip_date
),
daily_with_lead AS (
    SELECT
        trip_date,
        total_fare_inr,
        LEAD(total_fare_inr) OVER (ORDER BY trip_date ASC) AS next_day_fare
    FROM daily
)
SELECT
    trip_date,
    total_fare_inr,
    next_day_fare
FROM daily_with_lead
WHERE next_day_fare < 0.85 * total_fare_inr
ORDER BY trip_date ASC;

-- ----------------------------------------------------------------------------
-- TASK 3: Running total over 'daily' for all 90 days.
-- Verification numbers:
--   * Last cumulative_fare_inr (on 2026-03-31) = 193530.00
--   * SELECT SUM(fare_inr) FROM trips         = 193530.00
-- ----------------------------------------------------------------------------
WITH daily AS (
    SELECT
        trip_date,
        ROUND(SUM(fare_inr), 2) AS total_fare_inr
    FROM trips
    GROUP BY trip_date
)
SELECT
    trip_date,
    total_fare_inr,
    ROUND(SUM(total_fare_inr) OVER (ORDER BY trip_date ASC), 2) AS cumulative_fare_inr
FROM daily
ORDER BY trip_date ASC;

SELECT ROUND(SUM(fare_inr), 2) AS overall_total_fare FROM trips;

-- ----------------------------------------------------------------------------
-- TASK 4: Final report over 'daily' combining prev_day_fare, next_day_fare,
-- cumulative_fare_inr, and 7-day moving average ma7_fare_inr (90 rows).
-- ----------------------------------------------------------------------------
WITH daily AS (
    SELECT
        trip_date,
        ROUND(SUM(fare_inr), 2) AS total_fare_inr
    FROM trips
    GROUP BY trip_date
)
SELECT
    trip_date,
    total_fare_inr,
    LAG(total_fare_inr) OVER (ORDER BY trip_date ASC) AS prev_day_fare,
    LEAD(total_fare_inr) OVER (ORDER BY trip_date ASC) AS next_day_fare,
    ROUND(SUM(total_fare_inr) OVER (ORDER BY trip_date ASC), 2) AS cumulative_fare_inr,
    ROUND(
        AVG(total_fare_inr) OVER (
            ORDER BY trip_date ASC
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS ma7_fare_inr
FROM daily
ORDER BY trip_date ASC;
