# Excel Day 01 — Foundations

**Date:** 31 December 2026  
**Track:** 90-Day Excel for Data Analysis

## Goal

The goal of Day 1 was to understand the basic structure of Excel and start using it practically rather than only learning definitions.

---

# 1. Dataset Used

| Employee | Department | Salary | Experience |
|---|---|---:|---:|
| Aman | Sales | 45000 | 2 |
| Riya | HR | 52000 | 3 |
| Kabir | Sales | 61000 | 5 |
| Neha | Finance | 58000 | 4 |
| Arjun | Sales | 48000 | 2 |

### Understanding the Dataset

Each **row** represents one employee.

Each **column** represents an attribute/feature of the employees.

Examples:

- `A4` → Kabir
- `C4` → Kabir's salary
- `C2:C6` → Salary range

---

# 2. Cells and Ranges

A cell reference identifies one cell.

Example:

```excel
C2
```

A range represents multiple cells.

Example:

```excel
C2:C6
```

This means all cells from C2 through C6.

---

# 3. Basic Excel Formulas

Excel formulas begin with:

```excel
=
```

Instead of hardcoding values:

```excel
=45000+52000+61000+58000+48000
```

it is better to reference cells:

```excel
=C2+C3+C4+C5+C6
```

This allows Excel to automatically recalculate the result when the underlying data changes.

---

# 4. Basic Functions

### SUM

Adds numeric values.

```excel
=SUM(C2:C6)
```

### AVERAGE

Calculates the arithmetic mean.

```excel
=AVERAGE(C2:C6)
```

### MAX

Returns the largest value.

```excel
=MAX(C2:C6)
```

### MIN

Returns the smallest value.

```excel
=MIN(C2:C6)
```

---

# 5. COUNT vs COUNTA

### COUNT

Counts cells containing numeric values.

```excel
=COUNT(C2:C6)
```

If five employees exist but one salary is blank, COUNT on the salary column returns 4.

Therefore:

> COUNT does not automatically mean "number of employees."

It means the number of numeric cells in the selected range.

### COUNTA

Counts non-empty cells.

```excel
=COUNTA(A2:A6)
```

This can count employee names because the cells contain text.

### Key Difference

**COUNT → numeric cells**

**COUNTA → non-empty cells**

This is important when checking datasets for missing values.

---

# 6. Excel Tables

A dataset can be converted into an Excel Table using:

```text
Ctrl + T
```

When creating the table, make sure:

**My table has headers** is checked.

Tables make working with datasets easier by providing features such as filtering and sorting.

---

# 7. Filtering

Filtering controls which records are currently visible.

Example business request:

> Show only employees from the Sales department.

Filtering the Department column to `Sales` shows:

- Aman
- Kabir
- Arjun

The HR and Finance employees are **not deleted**.

Their rows are simply hidden from the current view.

### Important

> Filtering changes what we see, not the underlying dataset.

---

# 8. Sorting

Sorting changes the order of records.

Example:

> Show employees from highest salary to lowest salary.

This can be done using:

**Salary → Sort Largest to Smallest**

### Sorting vs Filtering

**Sorting → changes the order of records.**

**Filtering → controls which records are visible.**

They can also be combined.

Example:

> Show only Sales employees and arrange them from highest salary to lowest salary.

---

# 9. Number Filters

Filters can also use conditions.

Example business request:

> Show employees with at least 3 years of experience.

Condition:

```text
Experience >= 3
```

Result:

| Employee | Experience |
|---|---:|
| Kabir | 5 |
| Neha | 4 |
| Riya | 3 |

This demonstrated that filtering can be based on conditions rather than only exact values.

---

# 10. Autofill

Suppose annual salary is stored in column C.

Monthly salary for the first employee:

```excel
=C2/12
```

Instead of manually writing the formula for every employee, Excel's **fill handle** can copy the formula downward.

Excel automatically changes:

```excel
=C2/12
=C3/12
=C4/12
=C5/12
=C6/12
```

This introduced **relative cell references**.

---

# 11. Relative References

A reference such as:

```excel
C2
```

is relative.

When the formula is copied downward, Excel adjusts the reference based on the new position.

Example:

```excel
=C2/12
```

copied one row downward becomes:

```excel
=C3/12
```

This is useful when the same calculation must be performed for many rows.

---

# 12. Absolute References

Sometimes a cell should NOT change when a formula is copied.

Example:

A single cell contains a company-wide bonus rate.

If the bonus rate is stored in `G2`, writing:

```excel
=C2*G2
```

and copying downward causes:

```excel
=C2*G2
=C3*G3
=C4*G4
```

This is wrong because the bonus rate should always come from G2.

The solution is an **absolute reference**:

```excel
=C2*$G$2
```

Now when copied:

```excel
=C2*$G$2
=C3*$G$2
=C4*$G$2
```

The salary reference changes while the bonus-rate reference stays fixed.

### Mental Model

```text
C2     → can move
$G$2   → locked
```

---

# 13. Mixed References

Excel also supports:

```text
H2
$H$2
$H2
H$2
```

Meaning:

| Reference | Behaviour |
|---|---|
| `H2` | Row and column can move |
| `$H$2` | Row and column locked |
| `$H2` | Column locked |
| `H$2` | Row locked |

Mixed references were only introduced today and will be practiced later when there is a practical need for them.

### Shortcut

While editing a cell reference in a formula:

```text
F4
```

cycles through the different reference types.

Some keyboards may require:

```text
Fn + F4
```

---

# 14. Circular Reference — Small Mistake Learned From

Suppose product prices are in `D2:D100`, tax rate is in `H2`, and the result should go into E2.

Incorrect:

```excel
=E2*$H$2
```

The formula in E2 is referring to E2 itself.

This creates a **circular reference**.

Correct:

```excel
=D2*$H$2
```

The lesson:

> Always understand what each referenced cell represents instead of blindly writing formulas.

---

# 15. Salary Raise Exercise

Management introduced an annual raise rate.

The raise rate was stored separately from the employee dataset.

Example:

```text
Annual Raise = 10%
```

A formula used for new salary was:

```excel
=$I$2*C6+C6
```

Logic:

```text
Raise Amount = Current Salary × Raise Rate

New Salary = Current Salary + Raise Amount
```

A cleaner equivalent formula is:

```excel
=C6*(1+$I$2)
```

When the annual raise changed from 10% to 12%, all New Salary values automatically recalculated.

This demonstrated why assumptions should be referenced rather than hardcoded into every formula.

---

# 16. Separating Data and Assumptions

Instead of putting business assumptions inside the employee dataset, they can be stored separately.

Example:

| Assumption | Value |
|---|---:|
| Annual Raise | 12% |
| Bonus Rate | 10% |
| Tax Rate | 18% |

The employee table should contain employee-level information.

The assumptions section should contain company-wide parameters.

This makes the workbook cleaner and allows assumptions to be changed from one place.

---

# Practice Questions From Day 1

### Q1

Which cell contains Kabir if Kabir is in column A, row 4?

**Answer:** `A4`

### Q2

What does one row represent in the employee dataset?

**Answer:** One employee/entity record.

### Q3

What does one column represent?

**Answer:** One feature/attribute across the records.

### Q4

How would you calculate total salary?

```excel
=SUM(C2:C6)
```

### Q5

How would you calculate average salary?

```excel
=AVERAGE(C2:C6)
```

### Q6

How would you find the highest salary?

```excel
=MAX(C2:C6)
```

### Q7

How would you find the lowest salary?

```excel
=MIN(C2:C6)
```

### Q8

What is the difference between COUNT and COUNTA?

**COUNT** counts numeric cells.

**COUNTA** counts non-empty cells.

### Q9

What is the difference between sorting and filtering?

**Sorting** changes the order of records.

**Filtering** changes which records are currently visible.

### Q10

Does filtering delete the hidden records?

**No.** It temporarily hides records that do not satisfy the filter.

### Q11

What happens when `=C2/12` is filled downward?

Excel automatically changes the relative reference:

```excel
=C3/12
=C4/12
=C5/12
...
```

### Q12

Why does this cause a problem?

```excel
=C2*G2
```

If G2 contains a company-wide rate, copying the formula downward also changes G2.

### Q13

How can G2 be locked?

```excel
$G$2
```

Example:

```excel
=C2*$G$2
```

### Q14

If product prices are in D2:D100 and the tax rate is stored in H2, what formula can be placed in E2?

```excel
=D2*$H$2
```

### Q15

Why is this wrong if entered inside E2?

```excel
=E2*$H$2
```

Because E2 refers to itself, creating a circular reference.

---

# Day 1 Key Takeaways

- Rows usually represent individual records.
- Columns represent attributes/features.
- Excel formulas start with `=`.
- Cell references make formulas dynamic.
- Ranges represent groups of cells.
- Functions simplify common calculations.
- COUNT and COUNTA solve different counting problems.
- Filtering hides records without deleting them.
- Sorting changes record order.
- Excel Tables make datasets easier to work with.
- Autofill avoids manually repeating formulas.
- Relative references change when copied.
- Absolute references remain locked.
- Business assumptions should be stored separately from raw data.
- A good spreadsheet should update automatically when its assumptions or source data change.

---

## Functions Learned

```excel
SUM()
AVERAGE()
MIN()
MAX()
COUNT()
COUNTA()
```

## Excel Features Practiced

```text
Cells and ranges
Excel Tables
Sorting
Filtering
Number Filters
Autofill / Fill Handle
Relative References
Absolute References
Basic Mixed References
Moving rows/columns
Separating data from assumptions
```

## Current Progress

**Excel Foundations:** 🟡 Developing

This was the first practical Excel session. The focus was not on memorizing many functions, but on understanding how spreadsheet data is structured and how formulas respond dynamically to changing data.
