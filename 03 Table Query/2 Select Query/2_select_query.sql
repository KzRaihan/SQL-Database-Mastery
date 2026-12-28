-- SELECT QUERY USE-CASE

-- 1. Create a Database
CREATE DATABASE IF NOT EXISTS University;

USE KzRaihan;

-- 2. Create a table
CREATE TABLE IF NOT EXISTS Students
    (
    ID CHAR(10) PRIMARY KEY,
    Name VARCHAR(20) NOT NULL,
    Age INT(2) CHECK(Age>18),
    Address VARCHAR(30),
    email VARCHAR(40) UNIQUE
    );

-- 3. Insert values
INSERT INTO Students
    (ID, Name, Age, Address, email)
VALUES
    (1, "KzRaihan", 23, "Dhaka", "kzraihan@gmail.com"),
    (2, "Kz", 20, "Mymensingh", "kz@gmail.com"),
    (3, "Raihan", 25, "Dhaka", "raihan@gmail.com");

-- 4. show the table data
SELECT *
FROM Students;

-- 5. see only the Name
SELECT Name
FROM Students;