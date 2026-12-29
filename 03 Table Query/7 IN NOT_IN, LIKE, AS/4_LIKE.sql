/*
Topic: LIKE operation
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
- Perform LIKE Operation
    - 1. Find all students name and age where name Start with Kz
*/
-- USE : %
SELECT Name, Age
FROM students
WHERE Name LIKE "Kz%";



-- USE : _
SELECT Name, Age
FROM students
WHERE Name LIKE "_z";


-- USE company_db
USE company_db;

-- From all tables
Show tables from company_db;

-- show the table records
SELECT *
FROM employees;

-- Task 1: Names STARTING with 'R'
SELECT first_name
FROM employees
WHERE first_name LIKE "R%";


-- Task 2: Names ENDING with 'an'
SELECT first_name
FROM employees
WHERE first_name LIKE "%an";

-- Task 3: Names CONTAINING 'im' anywhere
SELECT first_name
FROM employees
WHERE first_name LIKE "%im%";


-- Task 4: Second letter is 'a' (exactly one leading char)
SELECT first_name
FROM employees
WHERE first_name LIKE "_a%";

-- Task 5: NOT LIKE — inverse matching
SELECT first_name 
FROM employees 
WHERE first_name NOT LIKE '%im%';
