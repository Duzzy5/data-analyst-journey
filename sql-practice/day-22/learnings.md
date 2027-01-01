# Day 22 — My Learnings

## What I Studied

Today I entered intermediate SQL and learned:

- Subqueries
- Scalar subqueries
- Multi-row subqueries
- IN
- NOT IN
- JOIN vs subquery thinking

---

## Subqueries Were Initially Easy

The first type of subquery made sense quickly.

For example:

> Find employees earning more than average salary.

I understood that SQL first needs to calculate:

```text
Average Salary
```

and then compare every employee's salary against that result.

My mental model became:

```text
Small Question
     ↓
Get Answer
     ↓
Use Answer in Bigger Question
```

I was able to solve questions using:

- AVG
- MAX
- MIN
- `>`
- `<`
- `=`

without much difficulty.

---

## One Value vs Multiple Values

This was the most important new distinction.

A query like:

```sql
SELECT AVG(salary)
FROM employees;
```

returns one value.

Therefore:

```text
salary > one value
```

makes sense.

But a query such as:

```sql
SELECT department_id
FROM departments
WHERE location = 'Bangalore';
```

can return:

```text
1
8
```

Now I am dealing with multiple possible values.

That is where `IN` becomes useful.

---

## How I Understand IN

My mental model:

> IN checks whether the current value belongs to a list/set of possible values.

Example:

```text
Rahul department_id = 5

Possible IDs:
3, 5, 7

5 exists in that set
→ match
```

This explanation made IN much easier to understand.

---

## Manual IN vs Subquery IN

I learned that IN itself is not a subquery concept.

It can be used manually:

```sql
WHERE category IN ('Electronics', 'Accessories');
```

or with a dynamically generated list:

```sql
WHERE department_id IN (
    SELECT department_id
    FROM departments
    WHERE ...
);
```

---

## JOIN vs Subquery

I initially kept solving some questions using JOINs because I had spent the previous several days practicing JOINs.

For example, I used:

```text
employees JOIN departments
```

to filter employees by department name.

That query was valid.

However, the exercise was trying to teach me how the departments table could instead generate IDs for an outer employee query.

Important lesson:

> Multiple SQL solutions can be valid.

A subquery is not automatically better than a JOIN.

---

## NOT IN Was the Difficult Part

I struggled with:

> Find products that have never been ordered.

I started mixing:

- LEFT JOIN
- NOT IN
- order_id
- product_id

in the same solution.

My real problem was not remembering what entity I was trying to compare.

The mental trick that helped was:

```text
I am looking for ______
whose ______
is NOT IN
the list of ______.
```

For this problem:

```text
I am looking for PRODUCTS

whose PRODUCT_ID

is NOT IN

the list of ORDERED PRODUCT_IDs.
```

Then the relationship became obvious:

```text
products.product_id

NOT IN

order_items.product_id
```

---

## I Was Mixing Two Valid Strategies

For products that were never ordered, I initially started with a LEFT JOIN.

That was not actually a bad idea.

Two possible strategies are:

```text
LEFT JOIN
+
IS NULL
```

or:

```text
NOT IN
+
subquery
```

My mistake was trying to combine both approaches.

Lesson:

> Pick one strategy and follow it properly.

---

## Final NOT IN Question

The final question was:

> Find customers who have never placed an order.

I independently wrote:

```sql
SELECT customer_name AS Customer
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM orders
);
```

The mental relationship was:

```text
customers.customer_id

NOT IN

orders.customer_id
```

This question made NOT IN much clearer.

---

## Other Mistakes I Made

### Wrong output column

Sometimes I selected:

```text
emp_id
```

when the requested output was:

```text
department_id
```

I need to compare the requested output with my SELECT columns before running the query.

### Column ownership

I tried referencing:

```text
department_name
```

directly from `employees`.

But `department_name` belongs to `departments`.

This reminded me that I need to know which table actually owns the column I'm using.

---

## Current Confidence

Scalar subqueries: **Good**

AVG/MAX/MIN subqueries: **Good**

Manual IN: **Good**

IN with subqueries: **Good after explanation**

NOT IN: **Much clearer now**

JOIN vs subquery choice: **Developing**

Identifying the correct ID relationship: **Needs continued practice**

---

## Biggest Day 22 Takeaway

Before writing a subquery:

```text
What is the bigger question?
        ↓
What smaller question must SQL answer?
        ↓
What does the smaller query return?
```

Then:

```text
ONE VALUE
→ normal comparison

MULTIPLE VALUES
→ consider IN / NOT IN
```

And for membership questions:

```text
I am looking for WHAT?

Whose WHICH ID?

Is IN / NOT IN

the list of WHICH IDs?
```

This prevents me from randomly connecting columns.

---

## Next — Day 23

Next topics:

```text
EXISTS
NOT EXISTS
```

Main goal:

Understand why these exist even though I already know:

```text
IN
NOT IN
```

especially for questions like:

> Customers who have placed orders.

> Customers who have never placed orders.

I also need to understand why `NOT EXISTS` can be safer than `NOT IN` when NULL values are involved.
