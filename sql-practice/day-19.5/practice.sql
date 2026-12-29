```sql
-- ============================================
-- DAY 19.5 — SQL COMEBACK REVISION
-- Database: sql_company
-- ============================================


-- ============================================
-- BASIC SQL REVISION
-- ============================================

-- 1. Display all employees
SELECT *
FROM employees;


-- 2. Display employee name, salary and city
SELECT emp_name, salary, city
FROM employees;


-- 3. Employees earning more than 60,000
SELECT *
FROM employees
WHERE salary > 60000;


-- 4. Employees from Delhi
SELECT *
FROM employees
WHERE city = 'Delhi';


-- 5. Employees aged between 25 and 30 inclusive
SELECT *
FROM employees
WHERE age BETWEEN 25 AND 30;


-- 6. Employees ordered by highest salary
SELECT *
FROM employees
ORDER BY salary DESC;


-- 7. Top 5 highest-paid employees
SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 5;


-- 8. Unique employee cities
SELECT DISTINCT city
FROM employees;


-- 9. Total number of employees
SELECT COUNT(*)
FROM employees;


-- 10. Salary statistics
SELECT AVG(salary) AS average_salary
FROM employees;

SELECT MAX(salary) AS maximum_salary
FROM employees;

SELECT MIN(salary) AS minimum_salary
FROM employees;


-- ============================================
-- AGGREGATION REVISION
-- ============================================

-- Number of employees in each city
SELECT
    city,
    COUNT(*) AS employee_count
FROM employees
GROUP BY city;


-- Average salary by department ID
SELECT
    department_id,
    AVG(salary) AS average_salary
FROM employees
GROUP BY department_id;


-- Departments whose average salary exceeds 70,000
SELECT
    d.department_name,
    AVG(e.salary) AS average_salary
FROM departments d
INNER JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING AVG(e.salary) > 70000;


-- City containing the largest number of employees
SELECT
    city,
    COUNT(*) AS employee_count
FROM employees
GROUP BY city
ORDER BY employee_count DESC
LIMIT 1;


-- ============================================
-- JOIN REVISION
-- ============================================

-- Employee and department
SELECT
    e.emp_name AS Employee,
    d.department_name AS Department
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id;


-- Preserve every employee even if department is missing
SELECT
    e.emp_name AS Employee,
    d.department_name AS Department
FROM employees e
LEFT JOIN departments d
    ON e.department_id = d.department_id;


-- Preserve every department even if it has no employees
SELECT
    d.department_name AS Department,
    e.emp_name AS Employee
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id;


-- Departments with no employees
SELECT
    d.department_name AS Department
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
WHERE e.emp_id IS NULL;


-- Number of employees in every department
SELECT
    d.department_name AS Department,
    COUNT(e.emp_id) AS Employee_Count
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;


-- Department with highest employee count
SELECT
    d.department_name AS Department,
    COUNT(e.emp_id) AS Employee_Count
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY Employee_Count DESC
LIMIT 1;


-- ============================================
-- SELF JOIN REVISION
-- ============================================

-- Employee and manager
SELECT
    e.emp_name AS Employee,
    m.emp_name AS Manager
FROM employees e
INNER JOIN employees m
    ON e.manager_id = m.emp_id;


-- Employee salary and manager salary
SELECT
    e.emp_name AS Employee,
    e.salary AS Employee_Salary,
    m.emp_name AS Manager,
    m.salary AS Manager_Salary
FROM employees e
INNER JOIN employees m
    ON e.manager_id = m.emp_id;


-- Employees without managers
-- Simplest solution: SELF JOIN is not necessary
SELECT emp_name AS Employee
FROM employees
WHERE manager_id IS NULL;


-- Number of direct reports for each manager
SELECT
    m.emp_name AS Manager,
    COUNT(e.emp_id) AS Direct_Reports
FROM employees e
INNER JOIN employees m
    ON e.manager_id = m.emp_id
GROUP BY m.emp_id, m.emp_name;


-- Employees earning more than their managers
SELECT
    e.emp_name AS Employee,
    e.salary AS Employee_Salary,
    m.emp_name AS Manager,
    m.salary AS Manager_Salary
FROM employees e
INNER JOIN employees m
    ON e.manager_id = m.emp_id
WHERE e.salary > m.salary;


-- Manager with the largest number of direct reports
SELECT
    m.emp_name AS Manager,
    COUNT(e.emp_id) AS Direct_Reports
FROM employees e
INNER JOIN employees m
    ON e.manager_id = m.emp_id
GROUP BY m.emp_id, m.emp_name
ORDER BY Direct_Reports DESC
LIMIT 1;


-- ============================================
-- FINAL MIXED REVISION
-- ============================================

-- Delhi employees earning more than 50,000
SELECT
    emp_name AS Employee,
    salary
FROM employees
WHERE city = 'Delhi'
AND salary > 50000;


-- Average salary in each city
SELECT
    city,
    AVG(salary) AS Average_Salary
FROM employees
GROUP BY city;


-- Departments containing more than 2 employees
SELECT
    d.department_name AS Department,
    COUNT(e.emp_id) AS Employee_Count
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.emp_id) > 2;


-- Employees whose manager earns more than 100,000
SELECT
    e.emp_name AS Employee,
    m.emp_name AS Manager,
    m.salary AS Manager_Salary
FROM employees e
INNER JOIN employees m
    ON e.manager_id = m.emp_id
WHERE m.salary > 100000;


-- Manager whose direct reports have the highest average salary
SELECT
    m.emp_name AS Manager,
    AVG(e.salary) AS Average_Report_Salary
FROM employees e
INNER JOIN employees m
    ON e.manager_id = m.emp_id
GROUP BY m.emp_id, m.emp_name
ORDER BY Average_Report_Salary DESC
LIMIT 1;
```
