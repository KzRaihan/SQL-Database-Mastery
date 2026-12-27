## Topic: Table Constraints

### 1. Definition of Constraints:
- Constraints are rules applied to table columns to maintain data accuracy and integrity.

### 2. Difference Types of Constraints
```bash
    1. Primary Key   | UNIQUE + NOT NULL + one per table | Violation Result: ERROR 1062
    
    2. Foreign Key   | Value must exist in parent table  | Violation Result: ERROR 1452
    
    3. UNIQUE        | 	No duplicate values allowed      | Violation Result: ERROR 1062

    4. NOT NULL      | Column must always have a value   | Violation Result: ERROR 1048

    5. DEFAULT       | Fallback value when none provided 

    6. CHECK         | Custom business rule validation   | Violation Result: ERROR 3819

    7. AUTO_INCREMENT| Engine generates sequential numbers

```

