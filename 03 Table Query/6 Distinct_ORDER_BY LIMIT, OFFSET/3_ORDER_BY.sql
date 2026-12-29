/*
Topic: ORDER BY Practical OPerations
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
USE ORDER BY Operation:
    - 1. Single column, default ASC (ascending)
*/
SELECT first_name, department, salary
FROM employees
ORDER BY salary;

-- 2. DESC for highest first
SELECT first_name, salary
FROM employees
ORDER BY salary DESC;


-- 3. Multi-column: sort by department A→Z, then salary HIGH→LOW within each
SELECT first_name,department, salary
FROM employees
ORDER BY department ASC, salary DESC;

-- NNB:  NULL sorting: In MySQL, NULLs come first in ASC order, last in DESC. Control it explicitly with ORDER BY salary IS NULL, salary DESC if needed.