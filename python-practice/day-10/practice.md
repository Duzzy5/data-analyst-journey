# Day 10 — Pandas Practice

Use the following data:

| Employee | Department | Salary | Experience |
|---|---|---:|---:|
| Aman | IT | 55000 | 2 |
| Riya | HR | 48000 | 3 |
| Karan | Finance | 65000 | 5 |
| Neha | IT | 72000 | 6 |
| Arjun | Marketing | 50000 | 2 |

## Task 1

Create the dataset as a Python dictionary.

## Task 2

Convert the dictionary into a Pandas DataFrame called:

```python
employees
```

## Task 3

Find:

```text
1. Shape of the dataset
2. Total number of values
3. Number of dimensions
4. Column names
5. Index
6. Data type of every column
```

## Task 4

Retrieve only the `Salary` column.

## Task 5

Retrieve only the `Employee` column.

## Task 6

Check the type returned by:

```python
employees["Salary"]
```

Then check:

```python
employees[["Salary"]]
```

Explain why their types are different.

## Prediction Challenge

Before running the following code, predict the answer:

```python
employees.shape
```

Then predict:

```python
employees.size
```

Finally:

```python
employees.ndim
```

Write your predictions first and then run the code to verify them.
