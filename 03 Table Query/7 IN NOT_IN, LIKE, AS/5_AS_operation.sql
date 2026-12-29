/*
Topic: AS operation
*/

-- 1. Create New Database
CREATE DATABASE IF NOT EXISTS University;

USE University;

-- 2. SHOW all tables in University Database
SHOW TABLES FROM University;

-- Show all records
SELECT *
FROM students;

/*
- Perform AS Operation
    - 1. Find all students name into Student_name in Students table
*/
-- USE : %
SELECT Name AS Student_Name
FROM students



-- USE company_db
USE company_db;

-- From all tables
Show tables from company_db;

-- show the table records
SELECT *
FROM employees;

-- Task 1: 
SELECT 
    first_name AS Emp_Name,
    salary * 12 AS annual_salary,
    salary * 0.10 AS bonus

FROM employees
WHERE department IN ("Engineering", "HR")

