# Day 20 — GROUP BY + JOIN Reinforcement

## Main Goal

Today I reinforced how `GROUP BY`, aggregate functions, JOINs, and SELF JOINs work together in business questions.

The biggest mental model from today:

> **GROUP BY creates buckets. Aggregate functions calculate something inside those buckets.**

---

## 1. GROUP BY Mental Model

Instead of asking:

> "Where should I use GROUP BY?"

Ask:

> "What am I calculating something for?"

Examples:

| Business Requirement | Bucket | Calculation |
|---|---|---|
| Average salary per city | City | `AVG(salary)` |
| Total salary per department | Department | `SUM(salary)` |
| Employees per department | Department | `COUNT(emp_id)` |
| Highest salary per location | Location | `MAX(salary)` |
| Reports per manager | Manager | `COUNT(employee)` |

The words **each**, **per**, and **by** often reveal the grouping category.

---

## 2. JOIN → GROUP BY → Aggregate

When information exists across tables:

```text
JOIN
 ↓
Build the required dataset
 ↓
GROUP BY
 ↓
Create buckets
 ↓
COUNT / AVG / SUM / MAX / MIN
 ↓
Calculate something inside each bucket
```

Example:

```sql
SELECT
    d.department_name,
    AVG(e.salary) AS Average_Salary
FROM departments d
INNER JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;
```

Here:

- JOIN connects employees with departments.
- Department is the bucket.
- Employee salaries are the values inside each bucket.
- `AVG()` calculates the average for each bucket.

---

## 3. WHERE vs HAVING

### WHERE

Filters individual rows before grouping.

```sql
WHERE salary > 50000
```

### HAVING

Filters groups after aggregate calculations.

```sql
HAVING AVG(salary) > 60000
```

Example with multiple aggregate conditions:

```sql
HAVING AVG(e.salary) > 60000
   AND COUNT(e.emp_id) >= 3;
```

Meaning:

> Keep only department buckets having at least 3 employees AND an average salary above 60,000.

---

## 4. LEFT JOIN — Preserved Table

Mental question:

> **Which entity am I forbidden from losing?**

If every department must appear:

```sql
FROM departments d
LEFT JOIN employees e
```

If every employee must appear:

```sql
FROM employees e
LEFT JOIN departments d
```

Example:

> Every customer, including customers with zero orders.

The customer table must be preserved.

---

## 5. COUNT(*) vs COUNT(column)

When using LEFT JOIN:

```sql
COUNT(e.emp_id)
```

is often safer for counting matched employees.

An unmatched employee ID becomes `NULL`, and `COUNT(column)` ignores NULL.

Therefore an empty department can correctly show:

```text
Employee_Count = 0
```

---

## 6. Group by the Business Category

If the question asks:

> Employees per department location

then:

```sql
GROUP BY d.location
```

NOT:

```sql
GROUP BY d.department_id
```

because multiple departments may share the same location.

Always identify the actual bucket from the business requirement.

---

## 7. SELF JOIN + GROUP BY

For employee-manager relationships:

```text
e = employee/direct report
m = manager
```

Bridge:

```sql
e.manager_id = m.emp_id
```

If the question asks:

> Direct reports per manager

then:

```text
Bucket = manager
Calculation = COUNT(employee)
```

Therefore:

```sql
GROUP BY m.emp_id, m.emp_name
```

and:

```sql
COUNT(e.emp_id)
```

---

## 8. emp_id vs manager_id

Important SELF JOIN distinction:

```text
m.emp_id
```

identifies the manager currently represented by `m`.

But:

```text
m.manager_id
```

identifies **that manager's own manager**.

Therefore, when grouping direct reports by manager:

```sql
GROUP BY m.emp_id
```

not:

```sql
GROUP BY m.manager_id
```

---

## 9. Aggregate Function Selection

Translate the business word into the calculation:

```text
Average → AVG()
Total   → SUM()
Number  → COUNT()
Highest → MAX()
Lowest  → MIN()
```

But first ask:

> **What is my bucket?**

Then ask:

> **What am I calculating inside that bucket?**

---

## 10. Finding the Highest Aggregate

Suppose we calculate salary expense per manager.

First:

```sql
SUM(e.salary)
```

Then highest means:

```sql
ORDER BY SUM(e.salary) DESC
LIMIT 1;
```

`HAVING` is not required unless the business gives a condition on the aggregate.

Example:

```sql
HAVING SUM(e.salary) > 200000
```

would mean only groups whose total exceeds 200,000.

---

## Day 20 Mental Framework

For aggregation questions:

```text
What does the business want?
        ↓
Which tables contain the data?
        ↓
What is the bridge?
        ↓
Which rows must survive?
        ↓
What is my BUCKET?
        ↓
What am I calculating inside it?
        ↓
Do I need HAVING?
        ↓
Do I need ORDER BY / LIMIT?
```
