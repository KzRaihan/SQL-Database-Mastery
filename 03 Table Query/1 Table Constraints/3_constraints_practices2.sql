CREATE DATABASE IF NOT EXISTS KzRaihan;

USE KzRaihan;

DROP TABLE employees;

-- show tables
show tables;

-- DROP TABLE IF EXISTS employees;

-- 1. CREATE a Table with Proper Constraints
CREATE TABLE employees
(
    emp_id INT AUTO_INCREMENT,
    Name VARCHAR(30) NOT NULL,
    email VARCHAR(50) NOT NULL,
    department VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    hire_date DATE NOT NULL,
    city VARCHAR(50),
    Phone DECIMAL(11),
    is_active TINYINT DEFAULT 1,
    
    PRIMARY KEY(emp_id),
    UNIQUE(email, Phone)

);

-- 2. Insert Values in employees
INSERT INTO employees
    (
        Name, email,department,salary,hire_date,city, Phone, is_active
    )
VALUES
    (
        "KzRaihan", "kz@gmail.com", "CSE", "30000","2020-01-15", "DHA",01770428609,1
     ),
    (
        "Raihan", "raihan@gmail.com", "BBA", "40000","2020-01-16", "RAJ",01545678910,1
     ),
    (
        "Roshni", "roshni@gmail.com", "Medical", "50000","2020-01-15", "RAJ",01545678911,1
     ),
    (
        "kamruzzaman", "kzraihan@gmail.com", "CSE", "80000.50","2020-01-1", "GAZ",01445678912,0
     );


-- show the table
SELECT * From employees;
