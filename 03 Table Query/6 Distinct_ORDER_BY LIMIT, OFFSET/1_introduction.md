## Topic: DISTINCT, ORDER BY, LIMIT, OFFSET

### Introduction
- These SQL clauses are used to remove duplicate results, sort records, and control the number of returned rows.

### 1. DISTINCT 
- Returns unique values or Remove Duplicate Values.

- Example:
    ```bash 
    - SELECT DISTINCT department FROM students;

    DISTINCT across multiple columns = unique COMBINATIONS
        SELECT DISTINCT department, city
        FROM employees;

    ```


### Basic Syntax DISTINCT:
```bash
SELECT DISTINCT column_name
FROM Table_name
```

### 2. ORDER BY
- Sorts records in ascending or descending order.

```bash
Example: 
    SELECT DISTINCT department
    FROM students
    ORDER BY department ASC
    
```

### 3. LIMIT & OFFSET 
- LIMIT:  Restricts the number of returned rows.
- OFFSET: Skips a specified number of rows.


```bash
Example: 
    SELECT DISTINCT department
    FROM students
    ORDER BY department ASC
    LIMIT 5 OFFSET 0;    
```

```bash
Pagination Math:
┌──────────┬───────────────────────┬────────────────┐
│ Page     │ LIMIT n OFFSET m      │ Skips          │
├──────────┼───────────────────────┼────────────────┤
│ Page 1   │ LIMIT 3 OFFSET 0      │ 0 rows         │
│ Page 2   │ LIMIT 3 OFFSET 3      │ 3 rows         │
│ Page 3   │ LIMIT 3 OFFSET 6      │ 6 rows         │
│ Page N   │ OFFSET = (N-1) × size │ (N-1)×size     │
└──────────┴───────────────────────┴────────────────┘
```

### Real-world connection: 
    - Every "Load More" button and page-number bar you've ever clicked runs LIMIT ... OFFSET ... behind the scenes.


### The Priority Order:
```bash
SELECT DISTINCT
FROM table_name
WHERE condition
ORDER BY 
LIMIT
OFFSET
```
