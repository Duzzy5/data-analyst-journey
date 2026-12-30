```sql
-- ============================================
-- DAY 20
-- JOIN + GROUP BY REINFORCEMENT
-- Database: sql_company
-- ============================================


-- --------------------------------------------
-- 1. Average salary per city
-- Bucket: city
-- Calculation: AVG(salary)
-- --------------------------------------------

SELECT
    city,
    AVG(salary) AS Average_Salary
FROM employees
GROUP BY city;


-- --------------------------------------------
-- 2. Employee count per department
-- --------------------------------------------

SELECT
    d.department_name AS Department,
    COUNT(e.emp_id) AS Employee_Count
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name;


-- --------------------------------------------
-- 3. Departments containing more than
-- 2 employees
-- --------------------------------------------

SELECT
    d.department_name AS Department,
    COUNT(e.emp_id) AS Employee_Count
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.emp_id) > 2;


-- --------------------------------------------
-- 4. ALL departments including departments
-- with zero employees
-- --------------------------------------------

SELECT
    d.department_name AS Department,
    COUNT(e.emp_id) AS Employee_Count
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;


-- --------------------------------------------
-- 5. Highest salary in each department
-- Bucket: department
-- Calculation: MAX(salary)
-- --------------------------------------------

SELECT
    d.department_name AS Department,
    MAX(e.salary) AS Highest_Salary
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;


-- --------------------------------------------
-- 6. Departments whose average salary
-- is between 60,000 and 100,000
-- --------------------------------------------

SELECT
    d.department_name AS Department,
    AVG(e.salary) AS Average_Salary
FROM departments d
INNER JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING AVG(e.salary) BETWEEN 60000 AND 100000;


-- --------------------------------------------
-- 7. Total salary expense per department,
-- highest expense first
-- --------------------------------------------

SELECT
    d.department_name AS Department,
    SUM(e.salary) AS Total_Salary_Expense
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY Total_Salary_Expense DESC;


-- --------------------------------------------
-- 8. Employee count per department location
--
-- Important:
-- Multiple departments may share a location,
-- therefore the bucket is LOCATION.
-- --------------------------------------------

SELECT
    d.location AS Department_Location,
    COUNT(e.emp_id) AS Employee_Count
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.location;


-- --------------------------------------------
-- 9. Departments with at least 3 employees
-- AND average salary above 60,000
-- --------------------------------------------

SELECT
    d.department_name AS Department,
    COUNT(e.emp_id) AS Employee_Count,
    AVG(e.salary) AS Average_Salary
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.emp_id) >= 3
   AND AVG(e.salary) > 60000;


-- ============================================
-- SELF JOIN + AGGREGATION
-- ============================================


-- --------------------------------------------
-- 10. Managers with at least 2 direct reports
--
-- Bucket: manager
-- Calculation: COUNT(direct reports)
-- --------------------------------------------

SELECT
    m.emp_name AS Manager,
    COUNT(e.emp_id) AS Direct_Reports
FROM employees m
INNER JOIN employees e
    ON m.emp_id = e.manager_id
GROUP BY m.emp_id, m.emp_name
HAVING COUNT(e.emp_id) >= 2;


-- --------------------------------------------
-- 11. Manager with the highest total salary
-- expense among their direct reports
--
-- Bucket: manager
-- Calculation: SUM(report salaries)
-- --------------------------------------------

SELECT
    m.emp_name AS Manager,
    SUM(e.salary) AS Total_Report_Salary
FROM employees m
INNER JOIN employees e
    ON m.emp_id = e.manager_id
GROUP BY m.emp_id, m.emp_name
ORDER BY Total_Report_Salary DESC
LIMIT 1;


-- ============================================
-- IMPORTANT PATTERNS FROM DAY 20
-- ============================================

-- Average per category:
-- GROUP BY category
-- AVG(value)

-- Total per category:
-- GROUP BY category
-- SUM(value)

-- Count per category:
-- GROUP BY category
-- COUNT(id)

-- Filter aggregated groups:
-- HAVING aggregate_condition

-- Highest aggregate:
-- ORDER BY aggregate DESC
-- LIMIT 1
```
