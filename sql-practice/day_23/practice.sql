```sql
-- =====================================================
-- DAY 23 — EXISTS, NOT EXISTS & CASE BASICS
-- DAY 23 PART 1
-- =====================================================


-- =====================================================
-- PART 1: EXISTS
-- =====================================================


-- Q1. Customers who have placed at least one order

SELECT
    c.customer_name AS Customer
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
);


-- =====================================================
-- PART 2: NOT EXISTS
-- =====================================================


-- Q2. Customers who have never placed an order

SELECT
    c.customer_name AS Customer
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
);


-- =====================================================
-- PART 3: EXISTS WITH PRODUCTS
-- =====================================================


-- Q3. Products that have been ordered at least once

SELECT
    p.product_name AS Product,
    p.price AS Price
FROM products AS p
WHERE EXISTS (
    SELECT 1
    FROM order_items AS oi
    WHERE oi.product_id = p.product_id
);


-- Q4. Products that have never been ordered

SELECT
    p.product_name AS Product,
    p.price AS Price
FROM products AS p
WHERE NOT EXISTS (
    SELECT 1
    FROM order_items AS oi
    WHERE oi.product_id = p.product_id
);


-- =====================================================
-- PART 4: CASE
-- =====================================================


-- Q5. Salary category
--
-- salary < 60000       → Low
-- salary <= 100000     → Medium
-- otherwise            → High

SELECT
    emp_name AS Employee,
    salary,
    CASE
        WHEN salary < 60000 THEN 'Low'
        WHEN salary <= 100000 THEN 'Medium'
        ELSE 'High'
    END AS Salary_Category
FROM employees;


-- =====================================================
-- Q6. Age group
--
-- age < 25       → Young
-- age <= 30      → Mid
-- otherwise      → Senior

SELECT
    emp_name AS Employee,
    age,
    CASE
        WHEN age < 25 THEN 'Young'
        WHEN age <= 30 THEN 'Mid'
        ELSE 'Senior'
    END AS Age_Group
FROM employees;


-- =====================================================
-- Q7. Bonus eligibility
--
-- salary >= 60000 → Eligible
-- otherwise       → Not Eligible

SELECT
    emp_name AS Employee,
    salary,
    CASE
        WHEN salary >= 60000 THEN 'Eligible'
        ELSE 'Not Eligible'
    END AS Bonus_Eligibility
FROM employees;


-- =====================================================
-- IMPORTANT DAY 23 PATTERNS
-- =====================================================


-- EXISTS:
--
-- SELECT columns
-- FROM outer_table AS a
-- WHERE EXISTS (
--     SELECT 1
--     FROM inner_table AS b
--     WHERE b.foreign_key = a.primary_key
-- );


-- NOT EXISTS:
--
-- SELECT columns
-- FROM outer_table AS a
-- WHERE NOT EXISTS (
--     SELECT 1
--     FROM inner_table AS b
--     WHERE b.foreign_key = a.primary_key
-- );


-- CASE:
--
-- CASE
--     WHEN condition THEN 'Result'
--     WHEN condition THEN 'Result'
--     ELSE 'Result'
-- END AS New_Column


-- Mental model:
--
-- EXISTS
-- → Does at least one matching row exist?
--
-- NOT EXISTS
-- → Does no matching row exist?
--
-- CASE
-- → Which value/category should this row receive?
```
