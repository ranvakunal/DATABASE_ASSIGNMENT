-- ============================================================================
-- SESSION 12 - CTE Report (society_cte_report.sql)
-- Top 5 flats with the highest share of their own tower's yearly electricity units
-- (No window functions used)
-- ============================================================================

USE society_db;

WITH
-- Compute total yearly electricity units for each flat along with its tower
flat_totals AS (
    SELECT
        f.flat_id,
        f.tower,
        SUM(m.units_kwh) AS total_units
    FROM flats AS f
    INNER JOIN meter_readings AS m
        ON f.flat_id = m.flat_id
    GROUP BY f.flat_id, f.tower
),
-- Compute total yearly electricity units aggregated per tower
tower_totals AS (
    SELECT
        tower,
        SUM(total_units) AS tower_units
    FROM flat_totals
    GROUP BY tower
)
SELECT
    ft.flat_id,
    ft.tower,
    ft.total_units,
    ROUND(ft.total_units * 100.0 / tt.tower_units, 1) AS flat_share_pct
FROM flat_totals AS ft
INNER JOIN tower_totals AS tt
    ON ft.tower = tt.tower
ORDER BY flat_share_pct DESC, ft.flat_id ASC
LIMIT 5;
