## Topic: IN, NOT IN, LIKE, AS

### 1. Introduction
- These SQL operators and keywords are used to filter records based on multiple values, patterns, and column aliases.


### 2. IN 
- Matches any value in a specified list.

```bash
    SELECT student_name
    FROM students
    WHERE department IN ('CSE', 'EEE');
```

### 3. NOT IN
- Excludes specified values.

```bash
- Example: 
    SELECT student_name
    FROM students
    WHERE department NOT IN ('CSE', 'EEE');
```

- DANGER — NOT IN + NULL = Empty Result:


### 4. LIKE
- Searches for a specific text pattern.

```bash
    SELECT student_name , department
    FROM students
    WHERE department IN ('CSE', 'EEE')
    AND student_name LIKE '%Kz%';

- Here,
    - % : in LIKE matches zero or more characters (R%-> Rahim, Rahman, R).

    - _ : Matches Exactly one character (_ahim -> Rahim (5 letters, ends 'ahim'))
```

```bash

Pattern Cheat Sheet:
┌────────────┬─────────────────────────────────────┐
│ 'A%'       │ Starts with A                       │
│ '%a'       │ Ends with a                         │
│ '%cat%'    │ Contains 'cat'                      │
│ '_a%'      │ 2nd character is 'a'                │
│ '___'      │ Exactly 3 characters long           │
│ 'A%___'    │ Starts with A, ≥ 4 chars total      │
└────────────┴─────────────────────────────────────┘

```




### 5. AS
- Aliases give temporary names to columns and tables within one query.

```bash
    SELECT student_name AS name
    FROM students
```
