## Topic: Arithmetic Operation 


### Definition:
- Arithmetic operators are used to perform mathematical calculations on numerical values.

```bash

Operator	Operation	            Example
+	         Addition	            10 + 5 = 15
-	         Subtraction	        10 - 5 = 5
*	         Multiplication	        10 * 5 = 50
/	         Division	            10 / 5 = 2
%	         Modulus (remainder)	10 % 3 = 1
```


### Basic Syntax:
```bash
SELECT (Arithmetic Operations)
FROM (Table name)
WHERE (Condition)
```



### Real-World Examples
```bash
-- Calculate annual salary and 10% bonus for each employee
SELECT
    first_name,
    salary,
    salary * 12        AS annual_salary,
    salary * 0.10      AS bonus,
    salary + (salary * 0.10) AS total_compensation
FROM employees;
```

