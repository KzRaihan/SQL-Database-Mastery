CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

CREATE TABLE employees (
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

INSERT INTO employees (first_name, last_name, email, department, salary, hire_date, city, is_active)
VALUES
    ('Rahim',   'Uddin',   'rahim@company.com',   'Engineering', 85000.00, '2020-01-15', 'Dhaka',      1),
    ('Sara',    'Akter',   'sara@company.com',    'HR',          55000.00, '2019-03-22', 'Chittagong', 1),
    ('Tanvir',  'Hasan',   'tanvir@company.com',  'Engineering', 92000.00, '2018-07-10', 'Dhaka',      1),
    ('Nusrat',  'Jahan',   'nusrat@company.com',  'Finance',     78000.00, '2021-06-01', 'Sylhet',     1),
    ('Karim',   'Islam',   'karim@company.com',   'Marketing',   48000.00, '2022-02-14', 'Dhaka',      0),
    ('Fatema',  'Begum',   'fatema@company.com',  'Finance',     81000.00, '2017-11-30', 'Chittagong', 1),
    ('Arif',    'Chowdhury','arif@company.com',   'HR',          52000.00, '2023-01-05', 'Rajshahi',   1),
    ('Mim',     'Rahman',  'mim@company.com',     'Marketing',   61000.00, '2021-09-18', 'Dhaka',      1),
    ('Shakib',  'Ahmed',   'shakib@company.com',  'Engineering', 98000.00, '2016-04-12', 'Khulna',     1),
    ('Priya',   'Das',     'priya@company.com',   'Finance',     50000.00,  '2023-08-25', NULL,         0);


SELECT * 
FROM employees;

-- Calculate annual salary and 10% bonus for each employee
SELECT 
    first_name,
    salary,
    department,
    salary * 12   AS annual_salary,-- annual salary
    salary * 0.10 AS bonus,    -- 10% bonus
    salary + (salary * 0.10) AS total_compensation

FROM employees;
