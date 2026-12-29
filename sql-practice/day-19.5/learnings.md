# Day 19.5 — Comeback Revision

## What I Did Today

Today was mainly a comeback/revision session because I had not practiced SQL for some time.

Instead of restarting SQL from the beginning, I tried questions from the topics I had already studied to see what I actually remembered.

A lot of SQL was still somewhere in the back of my mind, but I was rusty while combining concepts.

---

## What Came Back Quickly

I was still comfortable with:

- SELECT
- WHERE
- AND
- ORDER BY
- LIMIT
- DISTINCT
- AVG, MAX and MIN
- Basic GROUP BY
- JOIN bridges
- Basic SELF JOIN logic

My syntax was rusty at some places, but I could usually recognize what the business question was asking.

---

## Important Things I Understood Better

### WHERE vs GROUP BY

At one point I tried using:

```sql
GROUP BY ('Delhi')
```

when I actually wanted to find employees from Delhi.

I understood that:

- WHERE filters individual rows.
- GROUP BY creates groups/buckets.
- HAVING filters groups after aggregation.

This is something I need to keep practicing.

---

### LEFT JOIN

I was confused about which table should be on the left.

The useful question is:

> Which entity am I not allowed to lose?

If I need every department, departments should be preserved.

If I need every employee, employees should be preserved.

This makes more sense than memorizing LEFT JOIN as something related to NULL.

---

### Primary Key and Foreign Key

My current mental model is:

- Primary Key identifies a row in its own table.
- Foreign Key refers to a row in another table.

I also revised:

- One-to-One
- One-to-Many
- Many-to-Many
- Junction tables

---

### SELF JOIN

SELF JOIN makes much more sense now.

There is no separate manager table.

Managers are also employees.

I can treat the same employees table in two roles:

```text
e = employee
m = manager
```

and connect them using:

```sql
e.manager_id = m.emp_id
```

One employee can also be another employee's manager.

---

## Mistakes I Made

- Used wrong column/table names because my SQL workspace was cluttered.
- Used `COUNT()` instead of `COUNT(*)`.
- Mixed WHERE and GROUP BY.
- Initially put the wrong table on the left side of LEFT JOIN.
- Used `e.AVG(e.salary)` instead of `AVG(e.salary)`.
- Sometimes selected different output columns from what the business question requested.
- Mixed employee and manager roles in SELF JOIN questions.
- Reversed salary comparisons once.
- Needed help understanding GROUP BY when combined with SELF JOIN.

---

## Something Useful I Did

While solving questions, I changed LIMIT values so I could inspect more rows and verify whether my reasoning matched the actual results.

This helped me understand what the query was doing instead of blindly assuming it was correct.

---

## Current Weak Areas

I still need more practice with:

1. GROUP BY intuition in more complicated queries.
2. JOIN + GROUP BY combinations.
3. Choosing which table should be preserved in LEFT JOIN.
4. SELF JOIN + aggregation.
5. Remembering the exact schema/table/column names.
6. Returning exactly the columns requested by the business question.

---

## Current Confidence

Basic SQL: **Good**

Aggregation: **Okay, needs reinforcement**

JOINs: **Improving**

SELF JOIN: **Much clearer than before**

Complex business questions: **Still developing**

---

## Biggest Takeaway

I did not actually forget SQL.

Most of the concepts came back once I started solving questions.

The bigger problem was combining concepts and translating a business requirement into the correct complete query.

Before writing SQL, I should think:

```text
What does the business want?
        ↓
Which tables contain the data?
        ↓
What is the relationship/bridge?
        ↓
Which rows must survive?
        ↓
Do I need filtering?
        ↓
Do I need grouping/aggregation?
        ↓
Do I need sorting or LIMIT?
```

The goal is not to memorize queries. The goal is to understand the data and construct the query myself.

## Next Session

Short reinforcement of:

- GROUP BY
- LEFT JOIN direction
- JOIN + aggregation
- SELF JOIN + aggregation

Then continue forward in the SQL roadmap instead of restarting old topics.
