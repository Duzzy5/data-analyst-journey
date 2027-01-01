# Day 21 — My Learnings

## What I Learned Today

Today I moved from two-table JOINs to proper multi-table JOINs.

I created and practiced with an e-commerce database containing:

- customers
- orders
- order_items
- products

This was the first day where I regularly worked with three-table and four-table JOINs.

---

## Biggest Thing That Clicked

A four-table JOIN is not some completely different SQL concept.

It is basically:

```text
Table A
   ↓
Table B
   ↓
Table C
   ↓
Table D
```

I just need to identify the bridge at every step.

For the e-commerce database:

```text
CUSTOMERS
    ↓
ORDERS
    ↓
ORDER_ITEMS
    ↓
PRODUCTS
```

---

## My First Mistake

In my first JOIN I wrote:

```sql
ON c.customer_id = c.customer_id
```

instead of:

```sql
ON c.customer_id = o.customer_id
```

This taught me that the ON condition must represent the actual bridge between the tables.

I should check:

> Am I actually connecting two tables, or accidentally comparing a column with itself?

---

## My First Four-Table JOIN

I successfully wrote a query connecting:

```text
customers
→ orders
→ order_items
→ products
```

to retrieve:

```text
Customer
Order
Product
Quantity
```

This made multi-table JOINs feel much less complicated.

---

## Important Lesson — Don't JOIN Everything

I sometimes included tables that were not required.

For example, to calculate units sold per product, I only need:

```text
ORDER_ITEMS → PRODUCTS
```

because:

```text
quantity → order_items
product_name → products
```

I do not need customers or orders for that question.

Before joining a table I should ask:

> Does this table provide required information or help connect to required information?

If not, I probably don't need it.

---

## Calculated Business Metrics

I learned to calculate:

```sql
price * quantity
```

to get the value of a purchased line item.

Then I combined it with aggregation:

```sql
SUM(price * quantity)
```

to calculate order totals and customer spending.

---

## GROUP BY Became More Useful

Yesterday I practiced:

```text
Bucket = ?
Calculation = ?
```

Today I applied that idea across multiple tables.

### Order total

```text
Bucket = Order
Calculation = SUM(price × quantity)
```

### Customer spending

```text
Bucket = Customer
Calculation = SUM(price × quantity)
```

### Product units sold

```text
Bucket = Product
Calculation = SUM(quantity)
```

This helped me solve more complicated business questions.

---

## Important Counting Mistake

I tried counting:

```sql
COUNT(order_items.order_id)
```

when the business question asked how many separate orders a customer placed.

The problem is that joining an order with order items can create multiple rows for the same order.

Example:

```text
Order 101 → Laptop
Order 101 → Mouse
Order 101 → Keyboard
```

There are three rows but still only ONE order.

This taught me to ask:

> What actual entity am I counting?

For number of customer orders, I can simply use:

```text
CUSTOMERS → ORDERS
```

and count:

```sql
COUNT(o.order_id)
```

I also learned that `COUNT(DISTINCT ...)` can be useful when JOINs duplicate an entity, although I will practice it properly later.

---

## Output Selection Mistake

Sometimes my JOIN logic was correct but I selected columns different from what the business question requested.

Before running a query I should compare:

```text
Required Output
vs
My SELECT columns
```

This is a small mistake but could matter in interviews and real analysis.

---

## Day 21 Boss Fight

The final problem was:

> Find the customer who spent the most money overall.

I independently identified:

```text
customers
    ↓
orders
    ↓
order_items
    ↓
products
```

Then:

```text
price × quantity
       ↓
SUM
       ↓
GROUP BY customer
       ↓
ORDER BY total DESC
       ↓
LIMIT 1
```

This combined:

- Multi-table JOINs
- Relationship mapping
- Calculated columns
- SUM
- GROUP BY
- ORDER BY
- LIMIT

This was the strongest query of the day.

---

## Current Confidence

Two-table JOINs: **Good**

Three-table JOINs: **Good**

Four-table JOINs: **Good foundation**

Relationship mapping: **Much better**

GROUP BY + JOINs: **Good**

Calculated columns: **Understood**

Business aggregation: **Improving strongly**

Avoiding unnecessary JOINs: **Needs practice**

Counting after JOINs: **Needs attention**

Exact output selection: **Needs attention**

---

## Main Day 21 Takeaway

Before writing a multi-table query:

```text
1. What does the business want?

2. Where does each required piece of information live?

3. What is the shortest relationship path connecting those tables?

4. What are the bridges?

5. What entity am I filtering/counting/grouping?

6. Do JOINs create duplicate rows?

7. What exact columns should my SELECT return?
```

Multi-table JOINs are mainly a relationship problem, not a syntax problem.

## Next Step

Continue forward from multi-table JOINs and relationship mapping toward the next stage of the SQL roadmap.
