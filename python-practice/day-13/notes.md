# Day 13 — Filtering Data in Pandas

## Goal

Learn how to filter rows from a DataFrame based on conditions.

The main idea:

```text
Business Question
      ↓
Identify Conditions
      ↓
Create Boolean Mask
      ↓
Filter DataFrame
      ↓
Analyze Matching Rows
```

---

# 1. Basic Filtering

Suppose:

```python
df["Salary"] > 60000
```

This does **not** return the filtered DataFrame.

It creates a Boolean Series:

```text
0    False
1    False
2     True
3     True
4    False
...
```

Each row is checked against the condition.

---

## Using the Boolean Mask

```python
df[df["Salary"] > 60000]
```

### Meaning

```text
df["Salary"] > 60000
        ↓
Create True / False values

df[Boolean Mask]
        ↓
Keep rows where value is True
```

Therefore:

```python
df[df["Salary"] > 60000]
```

means:

> Give me all rows where Salary is greater than 60000.

---

# 2. Filtering Text Values

Example:

```python
df[df["Department"] == "Finance"]
```

Meaning:

> Keep rows where Department is Finance.

Remember:

```text
=   → assignment

==  → comparison

!=  → not equal
```

---

# 3. AND — `&`

Suppose we want:

> Employees from IT AND earning above 60000.

There are two conditions:

```python
df["Department"] == "IT"
```

and:

```python
df["Salary"] > 60000
```

Combine them:

```python
df[
    (df["Department"] == "IT") &
    (df["Salary"] > 60000)
]
```

### Meaning

```text
Condition 1 must be True
           AND
Condition 2 must be True
```

Both conditions must be satisfied.

---

# 4. OR — `|`

Suppose we want:

> Employees from HR OR Finance.

```python
df[
    (df["Department"] == "HR") |
    (df["Department"] == "Finance")
]
```

With OR, at least one condition needs to be True.

```text
& → AND

| → OR
```

---

# 5. Parentheses Matter

When combining Pandas conditions, write:

```python
(condition1) & (condition2)
```

Example:

```python
(df["Department"] == "IT") & (df["Salary"] > 60000)
```

Avoid writing:

```python
df["Department"] == "IT" & df["Salary"] > 60000
```

Parentheses keep each Boolean condition separate and avoid operator-precedence problems.

---

# 6. Why `&` Instead of `and`?

A Pandas comparison such as:

```python
df["Salary"] > 60000
```

produces an entire Boolean Series.

Therefore, when combining Series conditions we commonly use:

```text
& → element-wise AND

| → element-wise OR
```

rather than normal Python:

```text
and
or
```

---

# 7. `isin()`

Suppose we want employees belonging to either:

```text
HR
Finance
```

We could write:

```python
df[
    (df["Department"] == "HR") |
    (df["Department"] == "Finance")
]
```

But Pandas provides a cleaner solution:

```python
df[
    df["Department"].isin(["HR", "Finance"])
]
```

### Syntax

```python
df["column"].isin([value1, value2, value3])
```

### Meaning

> Check whether each value in the column exists inside the provided list.

`isin()` becomes especially useful when checking many possible values.

---

# 8. `between()`

Suppose we want employees aged between 25 and 30.

```python
df[
    df["Age"].between(25, 30)
]
```

### Syntax

```python
df["column"].between(lower, upper)
```

### Meaning

Check whether each value falls between the lower and upper boundaries.

By default:

```text
lower boundary → included
upper boundary → included
```

Therefore:

```python
df["Age"].between(25, 30)
```

includes both:

```text
25
30
```

Equivalent basic logic:

```python
(df["Age"] >= 25) & (df["Age"] <= 30)
```

---

# 9. NOT — `~`

`~` can invert a Boolean condition.

Suppose:

```python
df["Department"].isin(["HR", "IT"])
```

identifies employees belonging to HR or IT.

Then:

```python
~df["Department"].isin(["HR", "IT"])
```

means:

> NOT HR or IT.

Filtering:

```python
df[
    ~df["Department"].isin(["HR", "IT"])
]
```

returns employees whose departments are outside that list.

---

## Simple NOT Condition

If we only want:

> Department is NOT IT

this is simpler:

```python
df[df["Department"] != "IT"]
```

Use `~` especially when negating expressions such as:

```python
isin()
```

---

# 10. Combining More Than Two Conditions

Suppose:

> IT employees earning above 60000 with at least 5 years of experience.

Break the problem into conditions:

```text
Department == IT

Salary > 60000

Experience >= 5
```

Then combine them:

```python
df[
    (df["Department"] == "IT") &
    (df["Salary"] > 60000) &
    (df["Experience"] >= 5)
]
```

The important skill is translating the English question into individual conditions.

---

# 11. Filtering + Selecting Columns

From Day 12:

```python
df.loc[ROWS, COLUMNS]
```

This can be combined with filtering.

Example:

```python
df.loc[
    df["Salary"] > 60000,
    ["Employee", "Salary"]
]
```

### Meaning

```text
ROWS
↓
Salary > 60000

COLUMNS
↓
Employee and Salary
```

This lets us return only the information relevant to the question.

---

# Questions Practised

## Q1

Which employees have Salary >= 70000?

```python
df[df["Salary"] >= 70000]
```

### Answer

```text
Karan
Priya
Rahul
```

---

## Q2

Show employees from Finance.

### Answer

```python
df[df["Department"] == "Finance"]
```

---

## Q3

Show employees younger than 30.

### Correct Answer

```python
df[df["Age"] < 30]
```

### Mistake Made

```python
df[df["Age"] > 30]
```

`>` means greater than, so this would find employees **older than 30**.

Remember:

```text
Age < 30 → younger than 30

Age > 30 → older than 30
```

---

## Q4

Show IT employees earning more than 60000.

### Answer

```python
df[
    (df["Department"] == "IT") &
    (df["Salary"] > 60000)
]
```

---

## Q5

Show employees belonging to HR OR Finance.

### Answer

```python
df[
    (df["Department"] == "HR") |
    (df["Department"] == "Finance")
]
```

---

## Q6

Solve the same problem using `isin()`.

### Answer

```python
df[
    df["Department"].isin(["HR", "Finance"])
]
```

---

## Q7

Find employees aged between 25 and 30.

### Answer

```python
df[
    df["Age"].between(25, 30)
]
```

---

## Q8

Find employees who are NOT from HR or IT.

### Answer

```python
df[
    ~df["Department"].isin(["HR", "IT"])
]
```

---

# Important Concept Question

What is the difference between:

```python
df["Salary"] > 60000
```

and:

```python
df[df["Salary"] > 60000]
```

### Answer

The first:

```python
df["Salary"] > 60000
```

creates a **Boolean Series** containing True and False.

The second:

```python
df[df["Salary"] > 60000]
```

uses that Boolean Series as a mask and returns the **actual rows satisfying the condition**.

Mental model:

```text
Condition
↓
True / False mask
↓
Apply mask to DataFrame
↓
Matching rows
```

---

# Syntax Cheat Sheet

```python
# Equal
df[df["Department"] == "IT"]

# Not equal
df[df["Department"] != "IT"]

# Greater than
df[df["Salary"] > 60000]

# Greater than or equal
df[df["Salary"] >= 60000]

# Less than
df[df["Age"] < 30]

# AND
df[
    (condition1) & (condition2)
]

# OR
df[
    (condition1) | (condition2)
]

# Values contained in a list
df[
    df["Department"].isin(["IT", "Finance"])
]

# Between two values
df[
    df["Age"].between(25, 30)
]

# NOT IN
df[
    ~df["Department"].isin(["IT", "HR"])
]
```

---

# Things Worth Remembering

## 1. Filtering is Boolean masking

Pandas is not magically understanding:

```python
df[df["Salary"] > 60000]
```

First:

```python
df["Salary"] > 60000
```

creates True/False values.

Those values decide which rows survive.

---

## 2. Break complicated questions apart

Don't try to write the entire Pandas expression immediately.

For:

> Finance or IT employees earning at least 70000.

Think:

```text
Condition 1
Department is Finance OR IT

Condition 2
Salary >= 70000
```

Then combine the conditions.

---

## 3. `isin()` prevents ugly OR chains

Instead of:

```python
(col == "IT") | (col == "HR") | (col == "Finance")
```

prefer:

```python
col.isin(["IT", "HR", "Finance"])
```

when appropriate.

---

## 4. Pandas builds on concepts already learned in NumPy

Boolean masks:

```text
NumPy → Boolean indexing

Pandas → Boolean filtering
```

The syntax changes, but the underlying idea is familiar.

---

# Day 13 Takeaway

The main lesson was:

> Filtering means converting a business requirement into Boolean conditions.

The core toolkit is:

```text
Comparison → == != > < >= <=

AND        → &

OR         → |

NOT        → ~

Multiple possible values → isin()

Range of values          → between()
```

The goal is not to memorize filter expressions.

The goal is to read something like:

> "Show Finance employees aged 25–35 earning above 60000."

and automatically start thinking:

```text
Department condition
        +
Age condition
        +
Salary condition
        ↓
Combine them
        ↓
Filter the DataFrame
```
