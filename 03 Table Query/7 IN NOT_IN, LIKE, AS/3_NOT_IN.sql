/*
Topic: NOT IN 
*/

-- 1. Create New Database
CREATE DATABASE IF NOT EXISTS University;

USE University;

-- 2. SHOW all tables in University Database
SHOW TABLES FROM University;

-- 3. Create new table name: Students
CREATE TABLE Students(
    ID INT PRIMARY Key AUTO_INCREMENT,
    Name VARCHAR(30) NOT NULL,
    Marks DECIMAL(5,2) NOT NULL,
    Age INT NOT Null
);

-- DROP TABLE students;


-- Show all records
SELECT *
FROM students;

/*
- Perform IN Operation
    - 1. Find all students name and age where the age is not 25, 26
*/
-- Way 1: Without Using the IN keyword
SELECT Name, Age
FROM students
WHERE Age=25 AND Age=26; 

-- Way 2: With using the IN Keyword
SELECT Name, Age
FROM students
WHERE Age NOT IN (25, 26)




-- 1. Create New Database
CREATE DATABASE IF NOT EXISTS company_db;

USE company_db;

SHOW TABLES FROM company_db;

-- show all employees records
SELECT *
FROM employees;


-- USE NOT IN
-- If the list contains a NULL, NOT IN returns NOTHING:
WHERE city NOT IN ('Dhaka', 'Khulna', NULL)   --  ZERO rows!
-- Because: x NOT IN (a, b, NULL)
--   = x != a AND x != b AND x != NULL
--   = UNKNOWN → filtered out. Every row dies.