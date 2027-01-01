# Day 21 — Multi-Table JOINs

## Main Goal

Today I learned how to work with business questions where the required information is spread across more than two tables.

The biggest idea:

> A multi-table JOIN is just a chain of normal JOINs connected through relationships.

---

# 1. Day 21 Database

We used an e-commerce database containing four tables.

## CUSTOMERS

```text
customer_id      PK
customer_name
city
```

## ORDERS

```text
order_id         PK
customer_id      FK
order_date
```

## ORDER_ITEMS

```text
order_item_id    PK
order_id         FK
product_id       FK
quantity
```

## PRODUCTS

```text
product_id       PK
product_name
category
price
```

---

# 2. Relationship Map

```text
CUSTOMERS
    │
    │ customer_id
    ↓
ORDERS
    │
    │ order_id
    ↓
ORDER_ITEMS
    │
    │ product_id
    ↓
PRODUCTS
```

The bridges are:

```sql
c.customer_id = o.customer_id
```

```sql
o.order_id = oi.order_id
```

```sql
oi.product_id = p.product_id
```

---

# 3. Multi-Table JOIN Syntax

## Two tables

```sql
SELECT columns
FROM table1 a
INNER JOIN table2 b
    ON a.key = b.key;
```

## Three tables

```sql
SELECT columns
FROM table1 a
INNER JOIN table2 b
    ON a.key = b.key
INNER JOIN table3 c
    ON b.key = c.key;
```

## Four tables

```sql
SELECT columns
FROM table1 a
INNER JOIN table2 b
    ON a.key = b.key
INNER JOIN table3 c
    ON b.key = c.key
INNER JOIN table4 d
    ON c.key = d.key;
```

A four-table JOIN is not a completely new concept.

It is simply:

```text
A
↓ bridge
B
↓ bridge
C
↓ bridge
D
```

---

# 4. Every JOIN Needs a Real Bridge

Incorrect:

```sql
ON c.customer_id = c.customer_id
```

This only compares a value with itself.

Correct:

```sql
ON c.customer_id = o.customer_id
```

The JOIN condition should represent the actual relationship between tables.

Mental check:

> Which column in my current table connects to the table I am adding?

---

# 5. Do Not JOIN Unnecessary Tables

If the business asks:

> Show product and units sold.

Required information:

```text
product_name → products
quantity     → order_items
```

Therefore:

```text
ORDER_ITEMS → PRODUCTS
```

may be enough.

We do not need `customers` or `orders` just because they exist.

Rule:

> Use the minimum relationship path required to answer the business question.

---

# 6. Junction Table

`order_items` acts as a junction between orders and products.

One order can contain many products.

One product can appear in many orders.

Therefore:

```text
ORDERS
   ↓
ORDER_ITEMS
   ↑
PRODUCTS
```

`ORDER_ITEMS` can also store information about the relationship itself, such as:

```text
quantity
```

---

# 7. Calculated Columns

SQL can calculate values directly inside SELECT.

Example:

```sql
p.price * oi.quantity AS Line_Total
```

If:

```text
Mouse price = 1500
Quantity = 2
```

then:

```text
Line Total = 3000
```

---

# 8. Aggregating Calculated Values

Total value of an order:

```sql
SUM(oi.quantity * p.price)
```

Mental model:

```text
Order 101 bucket

Laptop → 70000 × 1
Mouse  → 1500 × 2

SUM
 ↓
73000
```

Therefore:

```text
Bucket = Order
Calculation = SUM(quantity × price)
```

---

# 9. Customer Spending

For total spending per customer:

```text
CUSTOMER
   ↓
ORDERS
   ↓
ORDER_ITEMS
   ↓
PRODUCTS
```

Then:

```text
Bucket = Customer

Calculation =
SUM(price × quantity)
```

---

# 10. Units Sold vs Number of Purchases

Suppose Mouse appears in:

```text
Order 101 → quantity 2
Order 103 → quantity 1
Order 110 → quantity 3
```

Mouse has appeared in three order-item rows.

But total units sold are:

```text
2 + 1 + 3 = 6
```

Therefore:

```sql
SUM(quantity)
```

not:

```sql
COUNT(product_id)
```

Always identify exactly what the business metric means.

---

# 11. JOINs Can Multiply Rows

Suppose:

```text
Order 101
├── Laptop
├── Mouse
└── Keyboard
```

After joining `orders` with `order_items`, Order 101 appears three times.

Therefore:

```sql
COUNT(order_id)
```

after such a JOIN may incorrectly count one order multiple times.

Important question:

> What entity am I actually counting?

If the requirement is number of separate orders, count orders before unnecessarily joining to order items.

Another useful tool for future queries is:

```sql
COUNT(DISTINCT order_id)
```

which counts each unique order once.

---

# 12. Highest Aggregate Pattern

If we already have:

```sql
SUM(quantity)
```

per product, then finding the best-selling product means:

```sql
ORDER BY SUM(quantity) DESC
LIMIT 1;
```

Likewise, highest-spending customer:

```sql
ORDER BY SUM(price * quantity) DESC
LIMIT 1;
```

Mental pattern:

```text
GROUP
 ↓
CALCULATE
 ↓
ORDER DESC
 ↓
LIMIT 1
```

---

# 13. Day 21 Business-Thinking Framework

Before writing SQL:

```text
What output does the business want?
        ↓
Where does each output column live?
        ↓
Which tables are actually necessary?
        ↓
What relationship path connects them?
        ↓
What are the bridges?
        ↓
Do I need row filtering?
        ↓
What is my bucket?
        ↓
What am I calculating?
        ↓
HAVING?
        ↓
ORDER BY / LIMIT?
```

The goal is not to memorize four-table JOIN syntax.

The goal is to learn how to navigate a relational database.
