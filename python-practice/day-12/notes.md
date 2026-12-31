# Day 12 — Selecting Data in Pandas

## Dataset Used

```python
import pandas as pd

data = {
    "Employee": ["Aman", "Riya", "Karan", "Neha", "Arjun"],
    "Department": ["IT", "HR", "Finance", "IT", "Marketing"],
    "Age": [24, 27, 32, 29, 26],
    "Salary": [45000, 50000, 72000, 68000, 52000],
    "Experience": [2, 4, 8, 6, 3]
}

df = pd.DataFrame(data)
```

Dataset:

```text
  Employee Department  Age  Salary  Experience
0 Aman     IT          24   45000   2
1 Riya     HR          27   50000   4
2 Karan    Finance     32   72000   8
3 Neha     IT          29   68000   6
4 Arjun    Marketing   26   52000   3
```

---

# 1. Selecting One Column

## Syntax

```python
df["Salary"]
```

### Meaning

```text
df          → DataFrame
"Salary"    → column I want
```

This returns the `Salary` column as a **Pandas Series**.

General syntax:

```python
df["column_name"]
```

---

# 2. Selecting Multiple Columns

## Syntax

```python
df[["Employee", "Salary"]]
```

### Meaning

The inner part:

```python
["Employee", "Salary"]
```

is a list of column names.

We are asking Pandas:

> Give me the Employee and Salary columns.

General syntax:

```python
df[["column1", "column2"]]
```

This returns a **DataFrame**.

---

# 3. Single vs Double Brackets

```python
df["Salary"]
```

Returns:

```text
Series
```

While:

```python
df[["Salary"]]
```

returns:

```text
DataFrame
```

The difference is not only how the output looks.

The returned Pandas object is actually different.

---

# 4. `loc`

`loc` is used when selecting data using **labels**.

## General Syntax

```python
df.loc[row_label, column_label]
```

Think:

```text
loc → LOCATION USING LABELS
```

Example:

```python
df.loc[3, "Employee"]
```

### Breaking it down

```text
3           → row label
"Employee"  → column label
```

Result:

```text
Neha
```

---

# 5. Selecting an Entire Row with `loc`

```python
df.loc[2]
```

Means:

> Give me the row whose label is 2.

This returns Karan's row.

---

# 6. Selecting Specific Columns from a Row

```python
df.loc[2, ["Age", "Salary"]]
```

### Meaning

```text
2                   → row label
["Age", "Salary"]   → columns required
```

Result:

```text
Age          32
Salary    72000
```

---

# 7. Selecting Multiple Rows with `loc`

```python
df.loc[[1, 3]]
```

Means:

> Give me rows whose labels are 1 and 3.

Result contains:

```text
Riya
Neha
```

We can also select rows and columns together:

```python
df.loc[[1, 3], ["Employee", "Salary"]]
```

Meaning:

```text
Rows    → labels 1 and 3
Columns → Employee and Salary
```

---

# 8. Slicing with `loc`

```python
df.loc[1:3]
```

Returns labels:

```text
1
2
3
```

So we get:

```text
Riya
Karan
Neha
```

## Important

`loc` slicing includes the ending label.

```python
df.loc[1:3]
```

includes `3`.

This is different from normal Python slicing.

---

# 9. `iloc`

`iloc` selects data using **integer positions**.

Think:

```text
iloc → INTEGER LOCATION
```

General syntax:

```python
df.iloc[row_position, column_position]
```

---

# 10. Understanding Positions

For our DataFrame:

```text
Position    Column

0           Employee
1           Department
2           Age
3           Salary
4           Experience
```

And row positions are:

```text
0 → Aman
1 → Riya
2 → Karan
3 → Neha
4 → Arjun
```

Therefore:

```python
df.iloc[2, 3]
```

means:

```text
Row position 2    → Karan
Column position 3 → Salary
```

Result:

```text
72000
```

---

# 11. Selecting Multiple Columns with `iloc`

To get Karan's Age and Salary:

```python
df.iloc[2, [2, 3]]
```

Meaning:

```text
2       → Karan's row position
[2, 3]  → Age and Salary column positions
```

We can also use slicing:

```python
df.iloc[2, 2:4]
```

This selects positions:

```text
2 → Age
3 → Salary
```

Position `4` is excluded.

---

# 12. `loc` vs `iloc`

This is the main concept from Day 12.

```text
loc  → LABELS

iloc → INTEGER POSITIONS
```

Example:

```python
df.loc[2, "Salary"]
```

means:

> Row LABEL 2 and column LABEL Salary.

While:

```python
df.iloc[2, 3]
```

means:

> Row POSITION 2 and column POSITION 3.

Both happen to return:

```text
72000
```

But the way Pandas finds the value is different.

---

# 13. Why `loc` and `iloc` Can Look Similar

Our current index is:

```text
0
1
2
3
4
```

And our positions are also:

```text
0
1
2
3
4
```

Therefore, `loc` and `iloc` can initially look almost identical.

Consider instead:

```python
players = pd.DataFrame({
    "Player": ["Haaland", "Salah", "Saka"],
    "Goals": [28, 24, 16]
}, index=["MC", "LIV", "ARS"])
```

Now:

```python
players.loc["LIV"]
```

uses the **label** `"LIV"`.

While:

```python
players.iloc[1]
```

uses **position 1**.

Both return Salah's row for completely different reasons.

---

# 14. The Important Slicing Difference

### `loc`

```python
df.loc[1:3]
```

returns:

```text
1
2
3
```

Ending label is **included**.

### `iloc`

```python
df.iloc[1:3]
```

returns:

```text
1
2
```

Ending position is **excluded**.

Remember:

```text
loc  → endpoint included
iloc → endpoint excluded
```

---

# 15. Syntax Mistake to Avoid

Incorrect:

```python
df.loc(2, ["Age", "Salary"])
```

Correct:

```python
df.loc[2, ["Age", "Salary"]]
```

Same with `iloc`.

Incorrect:

```python
df.iloc(2, 2:4)
```

Correct:

```python
df.iloc[2, 2:4]
```

`loc` and `iloc` use square brackets `[]`.

---

# 16. Boolean Conditions

We also introduced the bridge toward filtering.

```python
df["Salary"] > 60000
```

This produces a **Boolean Series**.

Example:

```text
0    False
1    False
2     True
3     True
4    False
```

Why?

Pandas checks every Salary:

```text
45000 > 60000 → False
50000 > 60000 → False
72000 > 60000 → True
68000 > 60000 → True
52000 > 60000 → False
```

This is called a **Boolean mask**.

This concept is similar to Boolean masking in NumPy.

---

# 17. Using the Boolean Mask to Filter Rows

```python
df[df["Salary"] > 60000]
```

Meaning:

> Keep only rows where Salary > 60000 is True.

Result contains:

```text
Karan
Neha
```

because their salaries are above 60000.

---

# 18. Filtering Rows + Selecting Columns

```python
df.loc[df["Salary"] > 60000, ["Employee", "Salary"]]
```

Break the syntax apart:

```python
df.loc[
    df["Salary"] > 60000,
    ["Employee", "Salary"]
]
```

### Row section

```python
df["Salary"] > 60000
```

determines **which rows** we want.

### Column section

```python
["Employee", "Salary"]
```

determines **which columns** we want.

Therefore:

```text
df.loc[ROWS, COLUMNS]
```

is a useful mental model.

---

# Questions Practised

## Q1

What does this return?

```python
df["Department"]
```

### Answer

The Department column as a **Pandas Series**.

---

## Q2

What does this return?

```python
df[["Employee", "Salary"]]
```

### Answer

Employee and Salary columns as a **DataFrame**.

---

## Q3

Predict:

```python
df.loc[3, "Employee"]
```

### Answer

```text
Neha
```

Because:

```text
row label 3 + column label Employee
```

---

## Q4

Predict:

```python
df.iloc[1, 3]
```

### Answer

```text
50000
```

Because:

```text
row position 1    → Riya
column position 3 → Salary
```

---

## Q5

Which employees appear?

```python
df.loc[1:3]
```

### Answer

```text
Riya
Karan
Neha
```

Because `loc` includes the ending label.

---

## Q6

Which employees appear?

```python
df.iloc[1:3]
```

### Answer

```text
Riya
Karan
```

Because `iloc` follows normal Python slicing and excludes position 3.

---

## Q7

Select Karan's Age and Salary using `loc`.

### Answer

```python
df.loc[2, ["Age", "Salary"]]
```

---

## Q8

Select Karan's Age and Salary using `iloc`.

### Answer

```python
df.iloc[2, [2, 3]]
```

Or:

```python
df.iloc[2, 2:4]
```

---

## Q9

Suppose employee IDs are used as index labels:

```text
E101 → Aman
E102 → Riya
E103 → Karan
```

If I specifically want employee `E102`, should I naturally use `loc` or `iloc`?

### Answer

```text
loc
```

Because `E102` is an index **label**, not an integer position.

Example:

```python
df.loc["E102"]
```

---

# Final Prediction Questions

## What does this produce?

```python
df["Salary"] > 60000
```

### Answer

A Boolean Series containing `True` and `False`.

---

## What does this produce?

```python
df[df["Salary"] > 60000]
```

### Answer

All rows where Salary is greater than 60000.

---

## What does this produce?

```python
df.loc[df["Salary"] > 60000, ["Employee", "Salary"]]
```

### Answer

Only employees whose Salary is greater than 60000, with only:

```text
Employee
Salary
```

shown.

---

# Day 12 Mental Model

Don't memorize every example.

Remember this:

```text
Want ONE column?
        ↓
df["column"]


Want MULTIPLE columns?
        ↓
df[["column1", "column2"]]


Know the LABEL?
        ↓
df.loc[row_label, column_label]


Know the POSITION?
        ↓
df.iloc[row_position, column_position]


Want rows satisfying a condition?
        ↓
Boolean Mask


Want filtered rows + specific columns?
        ↓
df.loc[condition, columns]
```

---

# Concepts Worth Remembering

### 1. `loc` and `iloc` are not interchangeable

Even when they appear to produce the same answer:

```python
df.loc[2]
df.iloc[2]
```

they mean different things.

`loc` sees **label 2**.

`iloc` sees **position 2**.

---

### 2. A slice is interpreted differently

```python
df.loc[1:3]
```

includes `3`.

```python
df.iloc[1:3]
```

does not include `3`.

---

### 3. Boolean filtering does not magically search the DataFrame

This:

```python
df["Salary"] > 60000
```

first creates:

```text
False
False
True
True
False
```

Then Pandas uses those `True/False` values to decide which rows survive.

Understanding this is more useful than simply memorizing:

```python
df[df["Salary"] > 60000]
```

---

# Day 12 Takeaway

The main skill learned today was not just Pandas syntax.

It was learning how to tell Pandas:

> **Which rows do I want, and which columns do I want?**

The foundation is:

```text
loc  = labels
iloc = positions
```

The next step is using these ideas to perform more powerful filtering with multiple conditions.
