-- ============================================================================
-- SESSION 10 - JOINS - Part 2
-- Fictional College Fest Database (fest_db: students, events, registrations)
-- Compatible with MySQL & PostgreSQL
-- ============================================================================

USE fest_db;

-- ----------------------------------------------------------------------------
-- TASK 1: SELF JOIN on students.referred_by
-- Returns student_name as student and referrer's name as referred_by_name
-- for every referred student. Row count = 25 (matches 25 non-NULL referred_by).
-- ----------------------------------------------------------------------------
SELECT
    s.student_name AS student,
    ref.student_name AS referred_by_name
FROM students AS s
INNER JOIN students AS ref
    ON s.referred_by = ref.student_id
ORDER BY s.student_id ASC;

-- ----------------------------------------------------------------------------
-- TASK 2: Multiple-join query across registrations, students, events, and
-- second copy of students (ref) via LEFT JOIN so students without a referrer appear.
-- Confirmed row count: 200 rows
-- ----------------------------------------------------------------------------
SELECT
    r.reg_id,
    s.student_name,
    e.event_name,
    e.fee_inr,
    ref.student_name AS referred_by_name
FROM registrations AS r
INNER JOIN students AS s
    ON r.student_id = s.student_id
INNER JOIN events AS e
    ON r.event_id = e.event_id
LEFT JOIN students AS ref
    ON s.referred_by = ref.student_id
ORDER BY r.reg_id ASC;

-- ----------------------------------------------------------------------------
-- TASK 3: Insert five duplicate registrations (reg_id 201 to 205) repeating five
-- existing (student_id, event_id) pairs, then find duplicate pairs.
-- Confirmed row count: 5 rows, each with count 2
-- ----------------------------------------------------------------------------
INSERT INTO registrations (reg_id, student_id, event_id, reg_date)
VALUES
    (201, 1, 1, '2026-02-03'),
    (202, 1, 3, '2026-02-22'),
    (203, 1, 5, '2026-02-11'),
    (204, 1, 6, '2026-02-20'),
    (205, 2, 1, '2026-02-11');

SELECT
    s.student_name,
    e.event_name,
    COUNT(*) AS times_registered
FROM registrations AS r
INNER JOIN students AS s
    ON r.student_id = s.student_id
INNER JOIN events AS e
    ON r.event_id = e.event_id
GROUP BY r.student_id, r.event_id, s.student_name, e.event_name
HAVING COUNT(*) > 1
ORDER BY r.student_id ASC, r.event_id ASC;

-- ----------------------------------------------------------------------------
-- TASK 4: Full join of students and registrations (MySQL & PostgreSQL compatible)
-- using LEFT JOIN and RIGHT JOIN combined with UNION, explicit column list,
-- and ON conditions on every join.
-- Confirmed row count: 215 rows (205 registrations + 10 students with none)
-- ----------------------------------------------------------------------------
SELECT
    s.student_id,
    s.student_name,
    r.reg_id,
    r.event_id
FROM students AS s
LEFT JOIN registrations AS r
    ON s.student_id = r.student_id
UNION
SELECT
    s.student_id,
    s.student_name,
    r.reg_id,
    r.event_id
FROM students AS s
RIGHT JOIN registrations AS r
    ON s.student_id = r.student_id
ORDER BY student_id ASC, reg_id ASC;
