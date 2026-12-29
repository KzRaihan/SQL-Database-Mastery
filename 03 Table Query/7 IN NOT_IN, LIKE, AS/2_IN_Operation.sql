/*
Topic: IN 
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

-- 4. Insert values
INSERT INTO Students(Name, Marks, Age)
VALUES
    ("KzRaihan", 80, 23),
    ("Raihan", 98, 25),
    ("Kz", 95, 26);

-- Show all records
SELECT *
FROM students;

/*
- Perform IN Operation
    - 1. Find all students name and age where the age is 25, 26
*/
-- Way 1: Without Using the IN keyword
SELECT Name, Age
FROM students
WHERE Age=25 or Age=26; 

-- Way 2: With using the IN Keyword
SELECT Name, Age
FROM students
WHERE Age IN (25, 26)
