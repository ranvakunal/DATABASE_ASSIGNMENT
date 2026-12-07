-- ============================================================================
-- SESSION 11 - Subqueries
-- Fictional Housing Society Database (society_db: flats, meter_readings)
-- Database Engine: MySQL
-- ============================================================================

USE society_db;

-- ----------------------------------------------------------------------------
-- TASK 2: WHERE subquery returning every meter reading whose units_kwh is
-- above the overall average (overall AVG(units_kwh) = 282.7).
-- Row count returned: 286 rows
-- ----------------------------------------------------------------------------
SELECT
    reading_id,
    flat_id,
    reading_month,
    units_kwh,
    bill_inr
FROM meter_readings
WHERE units_kwh > (SELECT AVG(units_kwh) FROM meter_readings)
ORDER BY reading_id ASC;

-- ----------------------------------------------------------------------------
-- TASK 3: Nested subquery returning flat_id, tower, and bhk for flats whose
-- yearly total bill is above the average yearly bill per flat (25442.55 INR).
-- Flat count returned: 24 flats
-- ----------------------------------------------------------------------------
SELECT
    flat_id,
    tower,
    bhk
FROM flats
WHERE flat_id IN (
    SELECT flat_id
    FROM meter_readings
    GROUP BY flat_id
    HAVING SUM(bill_inr) > (
        SELECT SUM(bill_inr) / COUNT(DISTINCT flat_id)
        FROM meter_readings
    )
)
ORDER BY flat_id ASC;

-- ----------------------------------------------------------------------------
-- TASK 4: Correlated subquery in SELECT list showing flat_id, tower, and each
-- flat's total_units for the year.
-- Verification numbers:
--   * Sum of the 50 flat total_units values = 169617
--   * SELECT SUM(units_kwh) FROM meter_readings = 169617
-- ----------------------------------------------------------------------------
SELECT
    f.flat_id,
    f.tower,
    (
        SELECT SUM(m.units_kwh)
        FROM meter_readings AS m
        WHERE m.flat_id = f.flat_id
    ) AS total_units
FROM flats AS f
ORDER BY f.flat_id ASC;

SELECT SUM(units_kwh) AS overall_total_units FROM meter_readings;
