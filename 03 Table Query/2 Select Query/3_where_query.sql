/*
    Topic: WHERE QUERY
*/

-- 1. Create a DATABASE
CREATE DATABASE IF NOT EXISTS KzDB;

-- 2. Select the DATABASE
USE KzDB;


-- 3. Create a TABLE
-- CREATE TABLE Hello(
--     Id CHAR(5),
--     Name VARCHAR(20),
--     age INT
-- );

DROP TABLE Hello;

CREATE TABLE IF NOT EXISTS employees
(
    ID INT AUTO_INCREMENT,
    Name VARCHAR(30) NOT NULL,
    Email VARCHAR(40) NOT NULL,
    Course VARCHAR(50),
    Salary DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (ID),
    UNIQUE (Email)
);

-- 4. Insert value
INSERT INTO employees(Name, Email, Course, Salary)
VALUES
    ("Raihan", "kzraihan@gamil.com", "CSE", 30000),
    ("Kz", "kz@gmail.com", "DS", 45000),
    ("KzRaihan", "kzrai@gmail.com", "AI and ML", 50000); 

-- 5. show table
SELECT *
FROM employees


/*
    WHERE QUERY USE:
    show the Name of employees table that have Salary is greater than 30000 
*/
SELECT Name
FROM employees
WHERE (Salary>30000)

/*
    WHERE QUERY USE:
    show the all information of employees table that have Salary is greater than 30000 
*/
SELECT *
FROM employees
WHERE (Salary>30000)