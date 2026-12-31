```sql
-- =====================================================
-- DAY 21 — MULTI-TABLE JOINS
-- Database: ecommerce_db
-- =====================================================


-- =====================================================
-- 1. CUSTOMER + ORDER
-- Show customer name and order ID
-- =====================================================

SELECT
    c.customer_name AS Customer,
    o.order_id AS Order_ID
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id;


-- =====================================================
-- 2. ORDER + PRODUCT
-- Show products contained in each order
-- =====================================================

SELECT
    o.order_id AS Order_ID,
    p.product_name AS Product
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id;


-- =====================================================
-- 3. FIRST FOUR-TABLE JOIN
-- Customer + Order + Product + Quantity
-- =====================================================

SELECT
    c.customer_name AS Customer,
    o.order_id AS Order_ID,
    p.product_name AS Product,
    oi.quantity AS Quantity
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id;


-- =====================================================
-- 4. CUSTOMER + ORDER DATE
-- =====================================================

SELECT
    c.customer_name AS Customer,
    o.order_date AS Order_Date
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id;


-- =====================================================
-- 5. PRODUCT DETAILS FOR EVERY ORDER
-- =====================================================

SELECT
    o.order_id AS Order_ID,
    p.product_name AS Product,
    p.price AS Price,
    oi.quantity AS Quantity
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id;


-- =====================================================
-- 6. PRODUCTS PURCHASED BY VIBHAV
-- Full 4-table relationship traversal
-- =====================================================

SELECT
    p.product_name AS Product,
    oi.quantity AS Quantity
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id
WHERE c.customer_name = 'Vibhav';


-- =====================================================
-- 7. VALUE OF EACH PURCHASED LINE ITEM
-- Line Total = Price × Quantity
-- =====================================================

SELECT
    o.order_id AS Order_ID,
    p.product_name AS Product,
    p.price AS Price,
    oi.quantity AS Quantity,
    p.price * oi.quantity AS Line_Total
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id;


-- =====================================================
-- 8. TOTAL VALUE OF EACH ORDER
--
-- Bucket = Order
-- Calculation = SUM(quantity × price)
-- =====================================================

SELECT
    o.order_id AS Order_ID,
    SUM(oi.quantity * p.price) AS Order_Total
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id
GROUP BY o.order_id;


-- =====================================================
-- 9. TOTAL AMOUNT SPENT BY EACH CUSTOMER
--
-- Bucket = Customer
-- Calculation = SUM(price × quantity)
-- =====================================================

SELECT
    c.customer_name AS Customer,
    SUM(p.price * oi.quantity) AS Total_Spent
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name;


-- =====================================================
-- 10. TOTAL UNITS SOLD PER PRODUCT
--
-- Bucket = Product
-- Calculation = SUM(quantity)
-- =====================================================

SELECT
    p.product_name AS Product,
    SUM(oi.quantity) AS Units_Sold
FROM order_items AS oi
INNER JOIN products AS p
    ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name;


-- =====================================================
-- 11. BEST-SELLING PRODUCT BY UNITS
-- =====================================================

SELECT
    p.product_name AS Product,
    SUM(oi.quantity) AS Units_Sold
FROM order_items AS oi
INNER JOIN products AS p
    ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY Units_Sold DESC
LIMIT 1;


-- =====================================================
-- 12. CUSTOMERS WITH AT LEAST TWO ORDERS
--
-- Important:
-- Count ORDERS, not ORDER_ITEMS.
-- =====================================================

SELECT
    c.customer_name AS Customer,
    COUNT(o.order_id) AS Number_of_Orders
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) >= 2;


-- =====================================================
-- 13. HIGHEST-SPENDING CUSTOMER
-- DAY 21 BOSS FIGHT
-- =====================================================

SELECT
    c.customer_name AS Customer,
    SUM(p.price * oi.quantity) AS Total_Spent
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
ORDER BY Total_Spent DESC
LIMIT 1;


-- =====================================================
-- DAY 21 IMPORTANT PATTERNS
-- =====================================================

-- Relationship path:
-- customers
--     ↓
-- orders
--     ↓
-- order_items
--     ↓
-- products


-- Line value:
-- price * quantity


-- Total order value:
-- SUM(price * quantity)
-- GROUP BY order


-- Total customer spending:
-- SUM(price * quantity)
-- GROUP BY customer


-- Units sold:
-- SUM(quantity)
-- GROUP BY product


-- Highest aggregate:
-- ORDER BY aggregate DESC
-- LIMIT 1
```
