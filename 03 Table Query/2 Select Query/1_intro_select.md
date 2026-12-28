## Topic: Select and where Query

### Definition:
- SELECT is used to retrieve data from one or more database tables.

### The Core Structure

```bash
SELECT column_name        -- WHAT columns do I want?
FROM table_name           -- FROM which table?
WHERE condition           -- FILTER: which rows?
ORDER BY column           -- SORT: in what order?
LIMIT n;                  -- RESTRICT: how many rows?


- Write clauses in one order, but MySQL executes them in another:
        ┌──────────────────────────────────────────────────────────────┐
        │          WRITTEN ORDER        vs       EXECUTION ORDER       │
        │                                                              │
        │   1. SELECT  ──────────────▶           1. FROM    (tables)  │
        │   2. FROM    ──────────────▶           2. WHERE   (filter)  │
        │   3. WHERE   ──────────────▶           3. GROUP BY          │
        │   4. ORDER BY ─────────────▶           4. HAVING            │
        │   5. LIMIT   ──────────────▶           5. SELECT  (columns) │
        │                                  6. DISTINCT                 │
        │                                  7. ORDER BY (sort)          │
        │                                  8. LIMIT   (restrict)       │
        └──────────────────────────────────────────────────────────────┘
```

### Common Use-case:
1. See All Data Inside The Table
```bash
    SELECT *
    FROM Student_table;

```

2. See Specific Data inside the table
```bash
    SELECT Roll, Name, Department
    From Student_table;

```

3. See only one column (Name) inside the table
```bash
    SELECT Name
    From Student_table;
```

## WHERE Query

### Definition: 
    - The WHERE clause is used to filter records from a database table based on one or more specified conditions.

### Why is it used?
    - To retrieve only the records that match a specific condition instead of displaying all records.

### Basic Syntax:
```bash
    SELECT column_name
    FROM table_name
    WHERE condition;
```