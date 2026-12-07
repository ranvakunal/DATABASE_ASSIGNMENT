-- ============================================================================
-- SESSION 12 - CTE (WITH Clause)
-- Fictional Housing Society Database (society_db: flats, meter_readings)
-- Compatible with MySQL 8.0+ & PostgreSQL
-- ============================================================================

USE society_db;

-- ----------------------------------------------------------------------------
-- TASK 1: CTE 'flat_totals' returning flats whose total_bill is above the
-- average total_bill across flat_totals.
-- Confirmed flat count: 24 flats (matches Session 11 nested query)
-- ----------------------------------------------------------------------------
WITH flat_totals AS (
    SELECT
        flat_id,
        SUM(units_kwh) AS total_units,
        SUM(bill_inr) AS total_bill
    FROM meter_readings
    GROUP BY flat_id
)
SELECT
    flat_id,
    total_units,
    ROUND(total_bill, 2) AS total_bill
FROM flat_totals
WHERE total_bill > (SELECT AVG(total_bill) FROM flat_totals)
ORDER BY flat_id ASC;

-- ----------------------------------------------------------------------------
-- TASK 2: Multiple CTEs ('tower_totals' and 'grand_total') with CROSS JOIN
-- Returns 4 rows whose share_pct values sum to 100.0%.
-- ----------------------------------------------------------------------------
WITH tower_totals AS (
    SELECT
        f.tower,
        SUM(m.units_kwh) AS tower_units
    FROM flats AS f
    INNER JOIN meter_readings AS m
        ON f.flat_id = m.flat_id
    GROUP BY f.tower
),
grand_total AS (
    SELECT
        SUM(units_kwh) AS overall_units
    FROM meter_readings
)
SELECT
    t.tower,
    t.tower_units,
    ROUND(t.tower_units * 100.0 / g.overall_units, 1) AS share_pct
FROM tower_totals AS t
CROSS JOIN grand_total AS g
ORDER BY t.tower ASC;

-- ----------------------------------------------------------------------------
-- TASK 3: Recursive CTE ('WITH RECURSIVE') generating months 1 to 12 joined
-- to meter_readings using EXTRACT(MONTH FROM reading_month).
-- Confirmed row count: 12 rows
-- ----------------------------------------------------------------------------
WITH RECURSIVE months AS (
    SELECT 1 AS m
    UNION ALL
    SELECT m + 1
    FROM months
    WHERE m < 12
)
SELECT
    months.m AS month_num,
    SUM(mr.units_kwh) AS total_units,
    ROUND(SUM(mr.bill_inr), 2) AS total_bill
FROM months
LEFT JOIN meter_readings AS mr
    ON EXTRACT(MONTH FROM mr.reading_month) = months.m
GROUP BY months.m
ORDER BY months.m ASC;
