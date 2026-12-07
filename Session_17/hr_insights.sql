-- ============================================================================
-- SESSION 17 - SQL Project - HR Analysis
-- Fictional NBFC HR Database (nbfc_hr: departments, employees, performance_reviews)
-- Compatible with MySQL 8.0+ & PostgreSQL
-- ============================================================================

USE nbfc_hr;

-- ----------------------------------------------------------------------------
-- TASK 2: Department salary report (5 rows, each with headcount = 24)
-- Sorted by total_salary_bill_inr descending.
-- ----------------------------------------------------------------------------
SELECT
    d.dept_name,
    COUNT(e.emp_id) AS headcount,
    ROUND(AVG(e.monthly_salary_inr), 0) AS avg_salary_inr,
    MIN(e.monthly_salary_inr) AS min_salary_inr,
    MAX(e.monthly_salary_inr) AS max_salary_inr,
    SUM(e.monthly_salary_inr) AS total_salary_bill_inr
FROM departments AS d
INNER JOIN employees AS e
    ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name
ORDER BY total_salary_bill_inr DESC;

-- ----------------------------------------------------------------------------
-- TASK 3: Top dense salary ranks (1 to 3) per department
-- ----------------------------------------------------------------------------
WITH ranked_emp AS (
    SELECT
        d.dept_name,
        e.emp_name,
        e.designation,
        e.monthly_salary_inr,
        DENSE_RANK() OVER (PARTITION BY e.dept_id ORDER BY e.monthly_salary_inr DESC) AS salary_rank
    FROM employees AS e
    INNER JOIN departments AS d
        ON e.dept_id = d.dept_id
)
SELECT
    dept_name,
    emp_name,
    designation,
    monthly_salary_inr,
    salary_rank
FROM ranked_emp
WHERE salary_rank <= 3
ORDER BY dept_name ASC, salary_rank ASC, emp_name ASC;

-- ----------------------------------------------------------------------------
-- TASK 4: High-pay (> 1.3x dept avg) vs. low 2025 performance (rating <= 2)
-- ----------------------------------------------------------------------------
-- Insight: Several high-compensation employees earning over 1.3x their department average received low 2025 ratings (<= 2), warranting targeted performance calibration and retention/role review.
WITH dept_salary_stats AS (
    SELECT
        e.emp_id,
        e.emp_name,
        e.dept_id,
        d.dept_name,
        e.monthly_salary_inr AS salary,
        ROUND(AVG(e.monthly_salary_inr) OVER (PARTITION BY e.dept_id), 2) AS dept_avg
    FROM employees AS e
    INNER JOIN departments AS d
        ON e.dept_id = d.dept_id
)
SELECT
    s.emp_name,
    s.dept_name,
    s.salary,
    s.dept_avg,
    pr.rating
FROM dept_salary_stats AS s
INNER JOIN performance_reviews AS pr
    ON s.emp_id = pr.emp_id
WHERE pr.review_year = 2025
  AND pr.rating <= 2
  AND s.salary > 1.3 * s.dept_avg
ORDER BY s.dept_name ASC, s.salary DESC, s.emp_name ASC;
