## Topic: Comparison Operations

### Definition:
- Comparison operators are used to compare two values and return TRUE or FALSE.

### The Operation Table
```bash
Operator	Meaning	                  Example
 =	        Equal to	             department = 'HR'
 != or <>	Not equal to	         city != 'Dhaka'
 >	        Greater than	         salary > 60000
 <	        Less than	             salary < 50000
 >=	        Greater or equal         salary >= 85000
 <=	        Less or equal	         salary <= 55000
 <=>	    NULL-safe equal 	     salary <=> NULL (MySQL special)
 BETWEEN	Inclusive range	salary   BETWEEN 50000 AND 80000

```

### Basic Syntax:
```bash
SELECT *
FROM students
WHERE age >= 18; (Comparison Operation)
```