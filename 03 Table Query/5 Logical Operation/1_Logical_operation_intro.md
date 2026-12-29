## Topic: Logical AND, OR Operations

### Definition:
- Logical operators are used to combine multiple conditions in a SQL query.


```bash
Operator	    Meaning	                               Example
AND	       All conditions must be TRUE.	            age >= 18 AND department = 'CSE'
OR	       At least one condition must be TRUE.	    department = 'CSE' OR department = 'EEE'
NOT	       Reverses a condition.	                NOT department = 'CSE'
```

### Basic Syntax
```bash
SELECT *
FROM students
WHERE age >= 18 AND department = 'CSE';
```
