-- Topic: Logical Operation Practices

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

-- AND: BOTH conditions must be true
-- Engineering employees earning more than 90000
SELECT first_name,department,salary
FROM employees
WHERE department = "Engineering" AND salary > 90000;


-- OR: AT LEAST ONE condition true
-- People in HR or Finance
SELECT first_name, department
FROM employees
WHERE department = "HR" OR department = "Finance";

-- NOT: Negation
SELECT first_name, city
FROM employees
WHERE NOT city="Dhaka";