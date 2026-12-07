-- ============================================================================
-- SESSION 18 - Interview Questions + Final Revision
-- Fictional Gym Database (gym_db: plans, members, visits)
-- Compatible with MySQL 8.0+ (with PostgreSQL note on ANALYZE)
-- ============================================================================

USE gym_db;

-- ----------------------------------------------------------------------------
-- TASK 2a: Members who never visited (LEFT JOIN) -> 40 rows
-- ----------------------------------------------------------------------------
SELECT
    m.member_id,
    m.member_name,
    m.email
FROM members AS m
LEFT JOIN visits AS v
    ON m.member_id = v.member_id
WHERE v.visit_id IS NULL
ORDER BY m.member_id ASC;

-- ----------------------------------------------------------------------------
-- TASK 2b: Second-highest plan fee (subquery using MAX; no LIMIT/OFFSET)
-- Returns 1 row: 3900
-- ----------------------------------------------------------------------------
SELECT MAX(fee_inr) AS second_highest_fee_inr
FROM plans
WHERE fee_inr < (SELECT MAX(fee_inr) FROM plans);

-- ----------------------------------------------------------------------------
-- TASK 2c: Emails shared by more than one member (GROUP BY + HAVING) -> 5 rows
-- ----------------------------------------------------------------------------
SELECT
    email,
    COUNT(*) AS member_count
FROM members
GROUP BY email
HAVING COUNT(*) > 1
ORDER BY email ASC;

-- ----------------------------------------------------------------------------
-- TASK 3: Top 3 members by visit count within each plan (CTE + DENSE_RANK)
-- Confirmed row count returned: 17 rows
-- ----------------------------------------------------------------------------
WITH member_visits AS (
    SELECT
        m.plan_id,
        p.plan_name,
        m.member_id,
        m.member_name,
        COUNT(v.visit_id) AS visit_count
    FROM members AS m
    INNER JOIN plans AS p
        ON m.plan_id = p.plan_id
    LEFT JOIN visits AS v
        ON m.member_id = v.member_id
    GROUP BY m.plan_id, p.plan_name, m.member_id, m.member_name
),
ranked_members AS (
    SELECT
        plan_id,
        plan_name,
        member_id,
        member_name,
        visit_count,
        DENSE_RANK() OVER (PARTITION BY plan_id ORDER BY visit_count DESC) AS visit_rank
    FROM member_visits
)
SELECT
    plan_name,
    member_id,
    member_name,
    visit_count,
    visit_rank
FROM ranked_members
WHERE visit_rank <= 3
ORDER BY plan_id ASC, visit_rank ASC, member_id ASC;

-- ----------------------------------------------------------------------------
-- TASK 4: Optimization basics — EXPLAIN before & after secondary index
-- Refresh planner statistics first:
--   MySQL:      ANALYZE TABLE visits;
--   PostgreSQL: ANALYZE visits;
-- ----------------------------------------------------------------------------
ANALYZE TABLE visits;

EXPLAIN SELECT visit_id, visit_date FROM visits WHERE member_id = 25;
-- Plan BEFORE idx_visits_member_id:
--   type = ALL | possible_keys = fk_visit_member (or NULL if unindexed) | rows ~ 20000 | Extra = Using where
--   (SQLite check: SCAN visits)

CREATE INDEX idx_visits_member_id ON visits (member_id);

ANALYZE TABLE visits;

EXPLAIN SELECT visit_id, visit_date FROM visits WHERE member_id = 25;
-- Plan AFTER idx_visits_member_id:
--   type = ref | key = idx_visits_member_id | ref = const | rows ~ 79 | Extra = NULL
--   (SQLite check: SEARCH visits USING INDEX idx_visits_member_id (member_id=?))
