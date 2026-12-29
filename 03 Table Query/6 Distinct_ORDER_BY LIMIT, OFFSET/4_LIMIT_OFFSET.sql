/*
Topic: LIMIT and OFFSET Practical OPerations
*/

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS company_db;

USE company_db;

-- 2. Show all table inside the employees database
SHOW TABLES FROM company_db;

-- 3. Show all records in employees table
SELECT *
FROM employees

/*
USE LIMIT Operation:
    - 1. Top 6 highest paid employees
*/
SELECT first_name, department, salary
FROM employees
ORDER BY salary DESC
LIMIT 6;

-- 2. Page 2 with 3 rows per page (skip first 3)
SELECT first_name, salary
FROM employees
LIMIT 3 OFFSET 3;

-- example 2.1
SELECT first_name, salary
FROM employees
ORDER BY salary DESC
LIMIT 3 OFFSET 3; 

/* -- Explanation of above code
• OFFSET 3 skips the first 3 rows (the 1st, 2nd, and 3rd highest salaries).
• LIMIT 3 grabs the next 3 rows after skipping (the 4th, 5th, and 6th highest salaries)
*/

-- 3. Equivalent shorthand: LIMIT offset, count
SELECT first_name, salary
FROM employees
ORDER BY salary DESC
LIMIT 3 , 3; 

-- Example 3.2: after the 6 row then only see the 2 records
-- Syntax: LIMIT Skip number, see number
-- Syntax: LIMIT OFFSET_Number, LIMIT_Number;
SELECT *
FROM employees
LIMIT 6,2;