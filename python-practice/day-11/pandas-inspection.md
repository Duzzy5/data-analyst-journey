# Day 11 — Inspecting a Pandas DataFrame

Today I learned how to inspect and understand a dataset before starting analysis.

The main idea is simple:

> Before asking questions from the data, first understand what data you actually have.

---

## 1. Quick Dataset Inspection

### `head()`

```python
df.head()
```

Shows the first 5 rows by default.

```python
df.head(3)
```

Shows the first 3 rows.

Useful for quickly checking what the dataset looks like.

---

### `tail()`

```python
df.tail()
```

Shows the last 5 rows.

```python
df.tail(2)
```

Shows the last 2 rows.

This can sometimes reveal unusual rows at the end of a dataset.

---

### `sample()`

```python
df.sample(5)
```

Returns 5 random rows.

`head()` and `tail()` only show the beginning and end of the dataset. `sample()` helps inspect records from random positions.

---

## 2. Understanding Dataset Structure

```python
df.shape
```

Returns:

```text
(rows, columns)
```

For a DataFrame containing 10 rows and 5 columns:

```python
df.shape
# (10, 5)
```

---

```python
df.size
```

Returns the total number of values.

For 10 rows and 5 columns:

```text
10 × 5 = 50
```

---

Other useful attributes:

```python
df.ndim
df.columns
df.index
df.dtypes
```

- `ndim` → number of dimensions
- `columns` → column labels
- `index` → row index
- `dtypes` → datatype of each column

---

# 3. `info()` vs `describe()`

This is one of the important distinctions from today's lesson.

### `info()`

```python
df.info()
```

Helps understand the **structure and health** of the dataset.

It shows information such as:

- Number of rows
- Number of columns
- Column names
- Datatypes
- Non-null counts

If a dataset has 100 rows but:

```text
Salary    93 non-null
```

then 7 Salary values are missing.

---

### `describe()`

```python
df.describe()
```

Provides a statistical summary of numerical columns.

Common results include:

- `count`
- `mean`
- `std`
- `min`
- `25%`
- `50%`
- `75%`
- `max`

A useful mental model:

```text
info()      → What does my dataset look like structurally?

describe()  → What do the numbers in my dataset look like?
```

---

# 4. Attribute vs Method

A small Python concept that becomes important while using Pandas.

Some Pandas operations don't use parentheses:

```python
df.shape
df.size
df.columns
df.dtypes
```

These are **attributes**.

They describe information associated with the DataFrame.

Other operations use parentheses:

```python
df.head()
df.tail()
df.sample()
df.info()
df.describe()
```

These are **methods**.

They perform an operation.

A simple way to remember:

```text
Attribute → information about the object

Method → an operation the object can perform
```

---

# Conceptual Checkpoint

### Q1

A DataFrame contains 10 rows and 5 columns. What is:

```python
df.shape
```

**Answer:**

```text
(10, 5)
```

---

### Q2

What is:

```python
df.size
```

**Answer:**

```text
50
```

Because:

```text
10 rows × 5 columns = 50 values
```

---

### Q3

What does this return?

```python
df.head(3)
```

**Answer:** The first 3 rows.

---

### Q4

What does this return?

```python
df.tail(2)
```

**Answer:** The last 2 rows.

---

### Q5

A dataset contains 500,000 rows and I just want to inspect the first few records.

What should I use?

**Answer:**

```python
df.head()
```

---

### Q6

I suspect a column contains missing values. What can give me an immediate overview?

**Answer:**

```python
df.info()
```

Its non-null counts can reveal whether values are missing.

---

### Q7

I want the mean, minimum, maximum and standard deviation of numerical columns.

What should I inspect?

**Answer:**

```python
df.describe()
```

---

# Concepts Worth Remembering

## Don't immediately analyze an unfamiliar dataset

A common mistake is jumping directly into calculations.

A better workflow is:

```text
Receive dataset
      ↓
Look at some records
head / tail / sample
      ↓
Understand dimensions
shape / columns
      ↓
Inspect structure and missingness
info()
      ↓
Inspect numerical behaviour
describe()
      ↓
Start asking analytical questions
```

---

## `size` is not the number of rows

```python
df.size
```

means:

```text
rows × columns
```

If I only want the dimensions:

```python
df.shape
```

---

## `describe()` does not replace `info()`

A dataset can have reasonable averages while still having:

- Missing values
- Incorrect datatypes
- Unexpected columns

Statistical inspection and structural inspection answer different questions.

---

## `head()` is not necessarily representative

The first five rows are only the first five rows.

They may not represent the entire dataset.

That's why:

```python
df.sample()
```

can sometimes provide another useful perspective.

---

# Day 11 Takeaway

Today was not about doing complex analysis.

It was about developing the first habit of a Data Analyst:

> **Understand the dataset before trying to extract answers from it.**
