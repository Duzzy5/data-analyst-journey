```sql
-- =====================================================
-- DAY 22 — SUBQUERIES, IN AND NOT IN
-- =====================================================


-- =====================================================
-- PART 1: SCALAR SUBQUERIES
-- =====================================================


-- Q1. Employee(s) earning the highest salary

SELECT
    emp_name AS Employee,
    salary
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
);


-- Q2. Employees earning less than average salary

SELECT
    emp_name AS Employee,
    salary
FROM employees
WHERE salary < (
    SELECT AVG(salary)
    FROM employees
);


-- Q3. Employees older than average employee age

SELECT
    emp_name AS Employee,
    age
FROM employees
WHERE age > (
    SELECT AVG(age)
    FROM employees
);


-- Q4. Employee(s) earning the minimum salary

SELECT
    emp_name AS Employee,
    salary
FROM employees
WHERE salary = (
    SELECT MIN(salary)
    FROM employees
);


-- Q5. Products costing more than average product price

SELECT
    product_name AS Product,
    price AS Price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);


-- Q6. Delhi employees earning more than
-- the company average salary

SELECT
    emp_name AS Employee,
    salary,
    city
FROM employees
WHERE city = 'Delhi'
AND salary > (
    SELECT AVG(salary)
    FROM employees
);


-- =====================================================
-- PART 2: IN
-- =====================================================


-- Q7. Employees working in Bangalore departments

SELECT
    emp_name AS Employee,
    department_id AS Department_ID
FROM employees
WHERE department_id IN (
    SELECT department_id
    FROM departments
    WHERE location = 'Bangalore'
);


-- Q8. Employees belonging to Data Science or Cloud

SELECT
    emp_name AS Employee,
    department_id AS Department_ID
FROM employees
WHERE department_id IN (
    SELECT department_id
    FROM departments
    WHERE department_name IN ('Data Science', 'Cloud')
);


-- Q9. Products belonging to Electronics or Accessories
-- Manual IN example

SELECT
    product_name AS Product,
    category AS Category
FROM products
WHERE category IN ('Electronics', 'Accessories');


-- =====================================================
-- PART 3: NOT IN
-- =====================================================


-- Q10. Employees who do NOT work
-- in Bangalore departments

SELECT
    emp_name AS Employee,
    department_id AS Department_ID
FROM employees
WHERE department_id NOT IN (
    SELECT department_id
    FROM departments
    WHERE location = 'Bangalore'
);


-- Q11. Employees who do NOT belong
-- to Data Science or Cloud

SELECT
    emp_name AS Employee,
    department_id AS Department_ID
FROM employees
WHERE department_id NOT IN (
    SELECT department_id
    FROM departments
    WHERE department_name IN ('Data Science', 'Cloud')
);


-- Q12. Products that have never been ordered

SELECT
    product_name AS Product,
    price AS Price
FROM products
WHERE product_id NOT IN (
    SELECT product_id
    FROM order_items
);


-- Q13. Customers who have never placed an order

SELECT
    customer_name AS Customer
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM orders
);


-- =====================================================
-- IMPORTANT DAY 22 PATTERNS
-- =====================================================


-- Scalar subquery:
--
-- WHERE column > (
--     SELECT AVG(column)
--     FROM table
-- );


-- Multiple values:
--
-- WHERE id IN (
--     SELECT id
--     FROM another_table
-- );


-- Negative membership:
--
-- WHERE id NOT IN (
--     SELECT id
--     FROM another_table
-- );


-- Mental model:
--
-- ONE returned value
-- → =, >, <, >=, <=
--
-- MULTIPLE returned values
-- → IN / NOT IN
```
