## Topic: Introduction of Query

### 1. Definition of Query
- A query is a request or instruction sent to a database system to perform a specific operation on stored data.

- A query is a request sent to the database to perform an action — retrieve data, insert data, modify structure, or manage access.

### Basic SQL query structure
```bash
 SELECT column_name
 FROM table_name;
```


### 2. Classification of Query

- 1. Select Query
    - A query used exclusively to retrieve and display data from one or more tables without making any modifications to the database.

    - ```bash
        SELECT first_name, email, city 
        FROM students 
        WHERE city = 'Dhaka';
        ```

- 2. Parameter Query
    - A Parameter Query prompts the user to provide a value that is used as a condition to retrieve specific records.

    - ```bash
        SET @dept = 'CSE';

        SELECT *
        FROM students
        WHERE department = @dept;
        ```
- 3. Crosstab Query
    - A Crosstab Query summarizes data by grouping values into rows and columns, making it easier to compare aggregated results.

    - ```bash
        SELECT
        department,
        SUM(CASE WHEN status = 'Active' THEN 1 ELSE 0 END) AS active,
        SUM(CASE WHEN status = 'Inactive' THEN 1 ELSE 0 END) AS inactive
        
        FROM students
        GROUP BY department;
        ```

- 4. Unmatched Query
    - An Unmatched Query identifies records in one table that do not have corresponding matching records in another table.

    - ```bash
        SELECT s.*
        FROM students s
        LEFT JOIN departments d
            ON s.department_id = d.department_id
        WHERE d.department_id IS NULL;
    ```

- 5. Action Query
    - An Action Query performs an operation that changes database records or structures, such as inserting, updating, or deleting data.

    - ```bash
        UPDATE students
        SET cgpa = 3.90
        WHERE student_id = 101;
        ```
    - some Action Queries
        - make table 
        - append
        - update
        - delete

    

## 3. Types of Query Language

- 3.1: QUEL (Query Language)
    - QUEL is a database query language used to retrieve and manipulate data in relational databases.

- 3.2: QBE (Query By Example)
    - QBE is a visual query language that allows users to retrieve data by filling in example values or conditions in a query table.

- 3.3: SQL (Structured Query Language)
    - SQL is a standard language used to create, retrieve, insert, update, and delete data in relational databases.

