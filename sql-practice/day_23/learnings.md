# Day 23 — My Learnings (Part 1)

## What I Studied

Today I learned:

- EXISTS
- NOT EXISTS
- Outer and inner tables
- SELECT 1
- Correlated subqueries
- Basic CASE statements

Day 23 is not fully complete yet. I stopped before CASE + aggregation because I was tired and will continue from there next session.

---

## EXISTS Was Confusing at First

Initially I understood the general idea but was confused about:

```sql
SELECT 1
```

and what "outer table" and "inner table" actually meant.

The explanation that helped me was:

```text
Outer table
= WHO/WHAT am I checking?

Inner table
= WHERE am I searching for evidence?

SELECT 1
= I don't need information from the matching row.
  I only care whether one exists.
```

---

## How I Understand EXISTS

For:

> Customers who have ordered.

I think:

```text
Take one customer
      ↓
Look inside orders
      ↓
Can I find at least one order
whose customer_id matches?
      ↓
YES → keep customer
NO  → remove customer
```

This is much easier than memorizing the syntax.

---

## SELECT 1

I learned that `1` is not some special value required by EXISTS.

EXISTS only cares whether the inner query finds a row.

Therefore:

```sql
SELECT 1
```

basically communicates:

> I don't need data from this row. I only care whether the row exists.

---

## Correlated Subquery

In:

```sql
WHERE o.customer_id = c.customer_id
```

the inner query uses the current customer's ID from the outer query.

My simple mental model:

> The inner query asks a question about the current outer row.

---

## NOT EXISTS

Once EXISTS made sense, NOT EXISTS was easy.

```text
EXISTS
→ matching row found
→ TRUE

NOT EXISTS
→ no matching row found
→ TRUE
```

For customers who never ordered:

```text
Take customer
     ↓
Search orders
     ↓
No matching order?
     ↓
KEEP
```

---

## I Successfully Wrote EXISTS Queries

I was able to write queries for:

- Customers who have ordered.
- Customers who never ordered.
- Products that have been ordered.
- Products that have never been ordered.

This showed that I understood how to identify:

```text
Outer table
Inner table
Bridge
```

instead of only copying the customer/order example.

---

## CASE

I also started learning CASE.

My mental model:

```text
CASE
≈ IF / ELSE IF / ELSE
```

CASE lets SQL create conditional labels or values.

Example:

```text
salary
↓
Low / Medium / High
```

without requiring a `Salary_Category` column to already exist in the database.

---

## CASE Checks Top to Bottom

An important thing I learned:

> CASE stops at the first TRUE condition.

Therefore condition order matters.

If a broad condition appears before a more specific condition, SQL may classify the row too early.

---

## Boundary Mistakes

My CASE syntax was mostly correct, but I made mistakes around exact boundaries.

For example:

```text
> 60000
```

is different from:

```text
>= 60000
```

This reminded me that SQL can be syntactically correct while still giving the wrong business result.

I need to read words like:

```text
more than
at least
less than
up to
between
```

carefully.

---

## WHERE vs CASE

I understood that:

```text
WHERE
→ decides whether the row remains
```

while:

```text
CASE
→ decides what conditional value/label the row receives
```

CASE does not automatically filter rows.

---

## Current Confidence

EXISTS concept: **Good**

NOT EXISTS: **Good**

SELECT 1: **Understood**

Outer/inner table identification: **Good**

Correlated subquery basics: **Understood**

CASE syntax: **Good**

CASE business-rule translation: **Needs more practice**

CASE + aggregation: **Not studied yet**

---

## Next Session

Continue Day 23 from:

### CASE + Aggregation

Planned practice:

```text
Customer | Total_Spent | Customer_Segment
```

with rules such as:

```text
Total >= 100000 → VIP
Total >= 50000  → Premium
otherwise       → Regular
```

Then practice CASE with GROUP BY and realistic business segmentation before completing Day 23.
