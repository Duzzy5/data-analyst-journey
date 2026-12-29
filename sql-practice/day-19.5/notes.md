# Day 19.5 — SQL Comeback Revision

## Topics Revised

- SELECT, WHERE, AND
- DISTINCT
- ORDER BY and LIMIT
- Aggregate functions
- GROUP BY and HAVING
- Primary Keys and Foreign Keys
- Database relationships
- One-to-One, One-to-Many and Many-to-Many
- Junction/Bridge tables
- INNER JOIN
- LEFT JOIN
- SELF JOIN
- Business-question pattern recognition

---

## 1. Primary Key

A Primary Key uniquely identifies a row in its own table.

Example:

```sql
departments.department_id
employees.emp_id
```

Mental model:

> Primary Key = "Who am I?"

---

## 2. Foreign Key

A Foreign Key refers to a row in another table and helps establish relationships.

Example:

```sql
employees.department_id
```

references:

```sql
departments.department_id
```

Mental model:

> Foreign Key = "Who do I belong/refer to?"

---

## 3. Database Relationships

### One-to-One

One row relates to only one row on the other side.

Example:

```text
Employee ↔ Unique Employee ID Card
```

A UNIQUE constraint may be required on the foreign key to enforce the one-to-one rule.

### One-to-Many

One row can relate to many rows.

Example:

```text
Department → Many Employees
Customer   → Many Orders
```

### Many-to-Many

Many rows from one table can relate to many rows from another.

Example:

```text
Users ↔ Movies
```

Usually solved using a junction table:

```text
users
   ↓
watch_history
   ↓
movies
```

---

## 4. Bridges

A bridge tells us how tables/roles are related.

Employee → Department:

```sql
employees.department_id = departments.department_id
```

Employee → Manager:

```sql
e.manager_id = m.emp_id
```

Before writing a JOIN, identify the bridge.

---

## 5. WHERE vs GROUP BY vs HAVING

### WHERE

Filters individual rows.

```sql
SELECT emp_name, salary
FROM employees
WHERE city = 'Delhi'
AND salary > 50000;
```

Mental model:

> WHERE = Which rows do I want?

### GROUP BY

Creates groups/buckets so an aggregate can be calculated for each group.

```sql
SELECT city, AVG(salary)
FROM employees
GROUP BY city;
```

Mental model:

> GROUP BY = What categories do I want to calculate something for?

### HAVING

Filters groups after aggregation.

```sql
SELECT department_id, AVG(salary)
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 70000;
```

Mental model:

> HAVING = Which calculated groups do I want?

---

## 6. LEFT JOIN Mental Model

LEFT JOIN preserves every row from the LEFT table.

Ask:

> Which entity am I forbidden from losing?

If all employees must remain:

```sql
FROM employees e
LEFT JOIN departments d
```

If all departments must remain:

```sql
FROM departments d
LEFT JOIN employees e
```

LEFT JOIN is not simply "the JOIN used with NULL."

---

## 7. COUNT(*) vs COUNT(column)

`COUNT(*)` counts result rows.

`COUNT(column)` counts non-NULL values in that column.

When counting employees while preserving empty departments:

```sql
COUNT(e.emp_id)
```

is useful because an unmatched department produces a NULL employee ID, which should count as zero employees.

---

## 8. SELF JOIN

SELF JOIN means joining a table with itself.

It is not a separate JOIN type.

For employee-manager relationships:

```text
e = employee role
m = manager role
```

Bridge:

```sql
e.manager_id = m.emp_id
```

Example:

```sql
SELECT
    e.emp_name AS Employee,
    m.emp_name AS Manager
FROM employees e
INNER JOIN employees m
ON e.manager_id = m.emp_id;
```

Both `e` and `m` refer to the same `employees` table.

An employee can also be a manager.

---

## 9. SELF JOIN + Aggregation

To count direct reports:

```sql
SELECT
    m.emp_name AS Manager,
    COUNT(e.emp_id) AS Direct_Reports
FROM employees e
INNER JOIN employees m
ON e.manager_id = m.emp_id
GROUP BY m.emp_id, m.emp_name;
```

Mental model:

1. Connect employees to their managers.
2. Create one bucket for each manager.
3. Count employees inside each manager's bucket.

---

## 10. SQL Clause Order

Useful general order:

```sql
SELECT
FROM
JOIN
ON
WHERE
GROUP BY
HAVING
ORDER BY
LIMIT
```

---

## Common Mistakes From Today's Revision

### Wrong

```sql
e.AVG(e.salary)
```

### Correct

```sql
AVG(e.salary)
```

`AVG()` is a SQL function. `e.salary` is the column.

---

### Wrong

```sql
GROUP BY ('Delhi')
```

when trying to find Delhi employees.

### Correct

```sql
WHERE city = 'Delhi'
```

---

### Wrong thinking

```text
LEFT JOIN = JOIN used when NULL is involved
```

### Better thinking

```text
LEFT JOIN = preserve every row from the left table
```

---

## Business Question Framework

Before writing SQL, ask:

1. What does the business want?
2. Which table(s) contain the required information?
3. What is the bridge?
4. Which rows must be preserved?
5. Do I need filtering?
6. Do I need aggregation?
7. What should I group by?
8. Do I need HAVING?
9. Do I need sorting or LIMIT?

The goal is to recognize the SQL pattern from the business requirement instead of memorizing queries.
