# Day 10 — Introduction to Pandas

## What I Learned

Today I started learning Pandas.

Pandas is a Python library used for working with structured/tabular data. It is especially useful in Data Analytics because datasets commonly contain rows and named columns.

NumPy gave me the foundation for working with arrays, while Pandas makes it easier to work with data using meaningful column names.

---

## Creating a DataFrame

A Python dictionary can be converted into a Pandas DataFrame.

```python
import pandas as pd

data = {
    "Player": ["Haaland", "Salah", "Palmer"],
    "Goals": [28, 24, 18],
    "Assists": [7, 13, 11]
}

df = pd.DataFrame(data)
```

A DataFrame represents tabular data consisting of rows and columns.

---

## Inspecting a DataFrame

Several attributes can be used to understand the structure of a DataFrame.

```python
df.shape
```

Returns the dimensions of the DataFrame as:

```text
(rows, columns)
```

```python
df.size
```

Returns the total number of values in the DataFrame.

```python
df.ndim
```

Returns the number of dimensions.

A DataFrame is two-dimensional.

```python
df.columns
```

Returns the column labels.

```python
df.index
```

Returns information about the row index.

```python
df.values
```

Returns the underlying values.

```python
df.dtypes
```

Returns the data type of each column.

---

## Selecting a Column

A single column can be selected using:

```python
df["Goals"]
```

This returns a **Pandas Series**.

A Series can be thought of as a one-dimensional labeled collection of values.

---

## Single Brackets vs Double Brackets

This was an important concept from today's lesson.

```python
df["Goals"]
```

returns a:

```text
Series
```

While:

```python
df[["Goals"]]
```

returns a:

```text
DataFrame
```

Therefore, the difference is not only how the output looks.

The actual Pandas object returned is different.

Single brackets select a column as a Series.

Double brackets contain a list of column names and preserve the result as a DataFrame.

---

## NumPy Knowledge That Transfers to Pandas

Some concepts from NumPy already feel familiar in Pandas:

- `shape`
- `size`
- `ndim`
- values
- data types

This shows why learning NumPy before Pandas was useful.

---

## Main Takeaway

NumPy helped me understand arrays and numerical operations.

Pandas now allows me to work with structured datasets using rows and meaningful column names.

Instead of thinking only about positions in an array, I can perform operations using names such as:

```python
df["Goals"]
df["Player"]
df["Assists"]
```

This is much closer to how I will think about real datasets as a Data Analyst.
