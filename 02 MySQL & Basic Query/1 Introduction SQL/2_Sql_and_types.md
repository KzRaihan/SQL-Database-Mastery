## Topic: Introduction of Structure Query Language(SQL)

### Definition:
- SQL is standard language used to create, retrieve, insert, update and delete data in a relational databases.


### Types of SQL 
1. DML (Data Manipulation Language)
    - DML is used to insert, update, and delete data stored in database tables.

    - ```bash
        INSERT INTO students (student_name, department)
        VALUES ('Rahim', 'CSE');

        UPDATE students
        SET department = 'EEE'
        WHERE student_id = 101;

        DELETE FROM students
        WHERE student_id = 101;
        ```

    - Key Note:
        - There is not Physical Structure changes in Database or table
        - Performs
            - 1. Select (select from the table)
            - 2. Insert
            - 3. Update
            - 4. Delete


2. DDL (Data Definition Language)
    - DDL is used to create, modify, and drop database structures such as databases and tables.

    - ```bash
        CREATE TABLE students (
        student_id INT PRIMARY KEY,
        student_name VARCHAR(100)
        );

        ALTER TABLE students
        ADD email VARCHAR(100);

        DROP TABLE students;
    ```
    - Key Note:
        - There is Physical Structure changes in Database or table.

        - Performs
            - 1. Create (table)
            - 2. append (one column add in the table)
            - 3. drop (Del the table)


3. DCL (Data Control Language)
    - DCL is used to control database access and permissions for users.

    - ```bash
        GRANT SELECT, INSERT
        ON university.students
        TO 'user1'@'localhost';

        REVOKE INSERT
        ON university.students
        FROM 'user1'@'localhost';

        ```


4. DTL (Data Transaction Language)
    - DTL is used to manage database transactions and control whether changes are permanently saved or undone.

    - ```bash
        START TRANSACTION;

        UPDATE students
        SET department = 'CSE'
        WHERE student_id = 101;
        COMMIT;
    ```

### 3. SQL VS MySQL

#### SQL 
1. SQL is a query language. like (python, C, C++).

2. SQL is a language, not software.

3. Used to communicate with relational databases.

4. Defines commands such as SELECT, INSERT, and UPDATE.


#### MySQL
1. MySQL is a Relational **Database** Management System (RDBMS). (where we use the SQL query to find the relation between tables).

2. MySQL is database software.

3. Used to store, manage, and retrieve data.

4. Executes SQL commands to manage databases.


##### Remember:
    - SQL is the language.
    - MySQL: The database software that executes this SQL query.


### 4. Most Common Data Types of MySQL
```bash
- INT → Whole numbers.
- VARCHAR → Text with variable length.
- DECIMAL → Exact decimal values.
- DATE → Date only.
- DATETIME → Date and time.
- BOOLEAN → True or false.
- BLOB → Binary data.
- JSON → Structured JSON documents.
```
- Example

```bash
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100),
    age TINYINT,
    cgpa DECIMAL(3,2),
    is_active BOOLEAN,
    admission_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    additional_info JSON
);
```

### Basic Terminology
```bash
    CREATE -> Create a new table
    INSERT -> Data entry while the table exist.
    UPDATE -> Change the existing data while the table is exist.
    DELETE -> table exit, data exit, delete the existing data.
    DROP   -> Delete table.
```