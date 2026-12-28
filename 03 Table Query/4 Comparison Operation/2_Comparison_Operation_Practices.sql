-- Topic: Comparison Operation Practices

CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

CREATE TABLE IF NOT EXISTS employees (
    emp_id      INT AUTO_INCREMENT PRIMARY KEY,
    first_name  VARCHAR(50)  NOT NULL,
    last_name   VARCHAR(50)  NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    department  VARCHAR(50)  NOT NULL,
    salary      DECIMAL(10,2) NOT NULL,
    hire_date   DATE NOT NULL,
    city        VARCHAR(50),
    is_active   TINYINT DEFAULT 1
);

SELECT * 
FROM employees;

-- Task 1: Show Employees hired after 2020
SELECT *
FROM employees
WHERE hire_date > "2020-12-31";


-- Task 2: Show NOT Engineering department (both operators work)
SELECT first_name, department
FROM employees
-- WHERE department != "Engineering";
WHERE department <> "Engineering";


-- Task 3: Show BETWEEN is INCLUSIVE of both endpoints
SELECT first_name, salary
FROM employees
WHERE salary BETWEEN 50000 AND 85000;
