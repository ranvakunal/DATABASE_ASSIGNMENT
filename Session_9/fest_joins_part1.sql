-- ============================================================================
-- SESSION 9 - JOINS - Part 1
-- Fictional College Fest Database (fest_db: students, events, registrations)
-- Database Engine: MySQL
-- ============================================================================

USE fest_db;

-- ----------------------------------------------------------------------------
-- TASK 2: INNER JOIN registrations to students and events on their key columns
-- Confirmed row count: 200 rows
-- ----------------------------------------------------------------------------
SELECT
    r.reg_id,
    s.student_name,
    e.event_name,
    e.fee_inr,
    r.reg_date
FROM registrations AS r
INNER JOIN students AS s
    ON r.student_id = s.student_id
INNER JOIN events AS e
    ON r.event_id = e.event_id
ORDER BY r.reg_id ASC;

-- ----------------------------------------------------------------------------
-- TASK 3: LEFT JOIN starting from students to registrations
-- Keeps only students with no registration (r.reg_id IS NULL), without subqueries.
-- Confirmed row count: 10 rows (student_id 51 to 60)
-- ----------------------------------------------------------------------------
SELECT
    s.student_id,
    s.student_name,
    s.branch,
    s.year
FROM students AS s
LEFT JOIN registrations AS r
    ON s.student_id = r.student_id
WHERE r.reg_id IS NULL
ORDER BY s.student_id ASC;

-- ----------------------------------------------------------------------------
-- TASK 4: RIGHT JOIN starting from registrations, keeping every event
-- Returns only events nobody registered for (r.reg_id IS NULL).
-- Confirmed row count: 2 rows (event_id 7 and 8)
-- ----------------------------------------------------------------------------
SELECT
    e.event_id,
    e.event_name,
    e.fee_inr,
    e.hall
FROM registrations AS r
RIGHT JOIN events AS e
    ON r.event_id = e.event_id
WHERE r.reg_id IS NULL
ORDER BY e.event_id ASC;
