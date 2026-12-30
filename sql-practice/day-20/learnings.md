
# Day 20 — My Learnings

## What I Practiced

Today was mainly reinforcement of:

- GROUP BY
- Aggregate functions
- JOIN + GROUP BY
- LEFT JOIN
- HAVING
- SELF JOIN + aggregation
- Business-question interpretation

I had already learned these concepts earlier, but I needed more practice combining them.

---

## Biggest Thing That Clicked

My best mental model for GROUP BY now is:

> **What is my bucket, and what am I calculating inside that bucket?**

Examples:

```text
Average salary per city

Bucket = city
Calculation = AVG(salary)
```

```text
Total salary expense per department

Bucket = department
Calculation = SUM(salary)
```

```text
Direct reports per manager

Bucket = manager
Calculation = COUNT(employee)
```

This feels easier than trying to memorize where GROUP BY goes.

---

## Things I Did Well

I was able to independently identify:

- `AVG()` for average salary.
- `SUM()` for salary expense.
- `MAX()` for highest salary.
- `COUNT()` for employee counts.
- `HAVING` for conditions on aggregate results.
- LEFT JOIN direction when I thought about which table needed to survive.
- Multiple conditions inside HAVING.

I also understood why employee count per department location requires:

```sql
GROUP BY location
```

instead of grouping by department.

---

## Mistakes I Made

### 1. Grouped by the wrong thing

For highest salary per department, I accidentally grouped by location.

This reminded me that the GROUP BY column should represent the actual bucket requested by the business question.

---

### 2. SELF JOIN grouping confusion

For reports per manager, I used:

```sql
GROUP BY m.manager_id
```

But this means grouping according to the manager's own manager.

The manager's identity is:

```sql
m.emp_id
```

So reports per manager should use:

```sql
GROUP BY m.emp_id, m.emp_name
```

---

### 3. Counted the wrong role

For direct reports, I initially counted the manager:

```sql
COUNT(m.emp_id)
```

The thing being counted is actually the employees/direct reports:

```sql
COUNT(e.emp_id)
```

Mental model:

```text
Manager = bucket
Employee = thing being counted
```

---

### 4. Boundary conditions

"At least 2" means:

```sql
>= 2
```

not:

```sql
> 2
```

I need to read these words carefully in business questions.

---

### 5. HAVING vs ORDER BY

I tried using HAVING when the requirement was to find the manager with the highest total report salary.

I understood that:

```text
HAVING
```

filters groups based on a condition.

But:

```text
highest
```

often means:

```sql
ORDER BY aggregate DESC
LIMIT 1
```

---

## GROUP BY Shortcut

Words like these are useful clues:

```text
each
per
by
```

Examples:

```text
salary PER department
→ department bucket

employees PER city
→ city bucket

reports PER manager
→ manager bucket

orders PER customer
→ customer bucket
```

This is not a rule to blindly follow, but it helps identify what the business question is grouping by.

---

## Current Confidence

Basic aggregation: **Good**

GROUP BY: **Much clearer**

HAVING: **Good**

JOIN + GROUP BY: **Improving strongly**

LEFT JOIN direction: **Understood**

SELF JOIN: **Understood**

SELF JOIN + aggregation: **Needs more natural practice**

Business-question recognition: **Improving**

---

## Day 20 Takeaway

Instead of immediately writing SQL, I should first identify:

```text
Bucket = ?
Calculation = ?
```

Then decide:

```text
Which tables?
What bridge?
Which JOIN?
WHERE?
GROUP BY?
HAVING?
ORDER BY?
LIMIT?
```

This makes complicated aggregation questions much easier to break down.

---

## Next: Day 21

Next I will move forward instead of doing more basic revision.

Main upcoming topic:

**Multi-table JOINs**

The goal will be to learn how SQL follows a chain of relationships when the required information is spread across three or more tables.
