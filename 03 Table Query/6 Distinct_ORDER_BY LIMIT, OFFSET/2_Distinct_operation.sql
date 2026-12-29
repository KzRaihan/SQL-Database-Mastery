/*
 - Distinct Relative all operations
*/
CREATE DATABASE IF NOT EXISTS company_db;

USE company_db;

-- show the table
SHOW TABLES FROM company_db;

-- Show all records in employees table
SELECT *
FROM employees;

/*
USE DISTINCT Clause
    - 1. What cities do our employees live in?
*/
SELECT DISTINCT city
FROM employees;

-- 2. DISTINCT across multiple columns = unique COMBINATIONS
SELECT DISTINCT department, city
FROM employees;

/*
NNB: 
    DISTINCT applies to the entire selected row combination, not just the first column. 
    SELECT DISTINCT a, b returns unique (a,b) pairs.
*/