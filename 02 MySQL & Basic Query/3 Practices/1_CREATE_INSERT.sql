-- 1. CREATE DATABASE 
CREATE DATABASE University;

USE University;
-- 2. CREATE Table
CREATE table Student(
    ID CHAR(5) PRIMARY KEY,
    Name VARCHAR(30),
    Department VARCHAR(10),
    CGPA double,
    Address VARCHAR(30)

);

-- 3. INSERT Values into Student table
INSERT INTO Student
    (ID, Name, Department, CGPA, Address)
VALUES
    (1, "KzRaihan", "CSE", 3.86, "Dhaka");

-- 4. Updates values into Student table
SET_SAFE_UPDATES = 0;
UPDATE Student
    SET Name = "Kamruzzaman Raihan"
    Where ID = 1;

SET_SAFT_UPDATES = 1;

-- 5. DELETE the Specific Data or value
DELETE From Student
    Where ID = 1

-- 6. Show the entire table values
Select * From University.Student

-- 7. Drop the table
drop table Student