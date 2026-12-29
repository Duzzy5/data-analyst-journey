# Day 10 — Pandas Quick Revision

## Import Pandas

```python
import pandas as pd
```

## Dictionary → DataFrame

```python
df = pd.DataFrame(data)
```

Remember:

```text
DataFrame ✅
DataFrames ❌
```

## Important DataFrame Attributes

```python
df.shape
df.size
df.ndim
df.columns
df.index
df.values
df.dtypes
```

### Meaning

- `shape` → `(rows, columns)`
- `size` → total number of values
- `ndim` → number of dimensions
- `columns` → column labels
- `index` → row labels/index
- `values` → underlying values
- `dtypes` → datatype of each column

## Selecting One Column

```python
df["Goals"]
```

Returns:

```text
Series
```

## Selecting Using Double Brackets

```python
df[["Goals"]]
```

Returns:

```text
DataFrame
```

## Remember

```python
type(df["Goals"])
```

→ Series

```python
type(df[["Goals"]])
```

→ DataFrame

### Core Idea

**Series = one-dimensional labeled data**

**DataFrame = two-dimensional tabular data**
