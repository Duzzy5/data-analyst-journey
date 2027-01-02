# Day 23 — EXISTS, NOT EXISTS & CASE Basics

> Day 23 is partially complete.  
> Next session continues with CASE + aggregation and business problems.

---

# 1. EXISTS

`EXISTS` checks whether an inner query returns **at least one matching row**.

Mental model:

> For the current outer row, can SQL find at least one matching row in the inner table?

Generic syntax:

```sql
SELECT columns
FROM outer_table AS a
WHERE EXISTS (
    SELECT 1
    FROM inner_table AS b
    WHERE b.foreign_key = a.primary_key
);
```

---

# 2. Outer Table vs Inner Table

Example:

```sql
SELECT c.customer_name
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
);
```

## Outer Table

```text
customers
```

The outer table contains the entities we are deciding whether to keep.

Mental question:

> WHO/WHAT am I checking?

## Inner Table

```text
orders
```

The inner table is where SQL searches for evidence/matching rows.

Mental question:

> WHERE am I looking for a match?

---

# 3. What Does SELECT 1 Mean?

Inside EXISTS we often write:

```sql
SELECT 1
```

The value `1` itself is not important.

`EXISTS` only cares:

> Did the inner query return at least one row?

It does not need the actual data from that row.

Therefore:

```sql
EXISTS (
    SELECT 1
    FROM orders
    ...
)
```

communicates:

> I only care whether a matching row exists.

---

# 4. EXISTS Example

Business question:

> Find customers who have placed at least one order.

```sql
SELECT c.customer_name AS Customer
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
);
```

For each customer:

```text
Current Customer
      ↓
Search orders
      ↓
Matching order found?
      ↓
YES → keep customer
NO  → remove customer
```

---

# 5. Correlated Subquery

In:

```sql
WHERE o.customer_id = c.customer_id
```

`o.customer_id` belongs to the inner query.

`c.customer_id` belongs to the outer query.

The inner query therefore depends on the current row of the outer query.

This is a **correlated subquery**.

Simple mental definition:

> A correlated subquery uses information from the current outer row.

---

# 6. EXISTS Stops at the Idea of Existence

Suppose Vibhav has 500 orders.

For the business question:

> Has Vibhav ever ordered?

SQL only needs to establish that at least one matching order exists.

The number of additional matching rows does not change the TRUE/FALSE result.

Mental model:

```text
Matching row found
       ↓
EXISTS = TRUE
```

---

# 7. NOT EXISTS

`NOT EXISTS` asks the opposite question:

> Can SQL find ZERO matching rows?

Example:

> Find customers who have never ordered.

```sql
SELECT c.customer_name AS Customer
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
);
```

Mental model:

```text
Matching row exists?

YES
→ NOT EXISTS = FALSE

NO
→ NOT EXISTS = TRUE
```

---

# 8. IN vs EXISTS

## IN

Mental model:

```text
Generate a set/list of values
        ↓
Is my value inside that set?
```

Example:

```sql
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
);
```

## EXISTS

Mental model:

```text
Take current outer row
        ↓
Can inner query find
a matching row?
        ↓
TRUE / FALSE
```

Both may sometimes solve the same business problem.

---

# 9. NOT IN vs NOT EXISTS

## NOT IN

Mental question:

> Is my value absent from the returned set?

## NOT EXISTS

Mental question:

> For this outer row, does no matching inner row exist?

`NOT EXISTS` is particularly useful for business questions such as:

- customers who never ordered;
- products never purchased;
- employees without matching records.

`NOT IN` can also behave differently when NULL values are involved. This will be reinforced later.

---

# 10. EXISTS Mental Framework

Before writing EXISTS:

```text
WHO/WHAT am I checking?
        ↓
Outer table

WHERE am I searching for evidence?
        ↓
Inner table

WHAT connects them?
        ↓
Bridge

Do I need the matching row's data?
        ↓
No → SELECT 1

Did at least one matching row exist?
        ↓
EXISTS
```

---

# 11. CASE Statement

`CASE` adds conditional logic to SQL.

It behaves similarly to:

```text
IF
ELSE IF
ELSE
```

Basic syntax:

```sql
CASE
    WHEN condition THEN 'Result'
    WHEN condition THEN 'Result'
    ELSE 'Result'
END AS New_Column
```

---

# 12. CASE Example

```sql
SELECT
    emp_name,
    salary,
    CASE
        WHEN salary < 60000 THEN 'Low'
        WHEN salary <= 100000 THEN 'Medium'
        ELSE 'High'
    END AS Salary_Category
FROM employees;
```

CASE can create categories that do not physically exist in the database.

---

# 13. CASE Checks Top to Bottom

CASE stops at the first TRUE condition.

Incorrect ordering:

```sql
CASE
    WHEN salary > 50000 THEN 'Medium'
    WHEN salary > 100000 THEN 'High'
END
```

A salary of 150000 already satisfies:

```text
salary > 50000
```

so SQL returns `Medium` before reaching the second condition.

Better:

```sql
CASE
    WHEN salary > 100000 THEN 'High'
    WHEN salary > 50000 THEN 'Medium'
    ELSE 'Low'
END
```

Condition order matters.

---

# 14. WHERE vs CASE

`WHERE` determines whether a row remains in the result.

```text
WHERE
→ filter rows
```

`CASE` determines what conditional value/label a row receives.

```text
CASE
→ classify / transform values
```

Example:

```sql
WHERE salary >= 60000
```

removes employees below 60000.

But:

```sql
CASE
    WHEN salary >= 60000 THEN 'Eligible'
    ELSE 'Not Eligible'
END
```

keeps everyone and labels them.

---

# 15. Boundary Conditions

Be careful with:

```text
>   greater than
>=  greater than or equal to
<   less than
<=  less than or equal to
```

Example:

```text
salary < 60000 → Low
salary 60000–100000 → Medium
salary > 100000 → High
```

A salary of exactly 60000 must not accidentally become `Low`.

---

# Day 23 Current Status

Completed:

- EXISTS
- NOT EXISTS
- Outer vs inner table
- SELECT 1
- Correlated subquery basics
- IN vs EXISTS intuition
- NOT IN vs NOT EXISTS intuition
- CASE basics
- CASE condition ordering
- CASE vs WHERE
- Boundary-condition practice

Next session:

- CASE + aggregate functions
- CASE + GROUP BY
- Business segmentation
- Mixed CASE problems
- Finish Day 23
