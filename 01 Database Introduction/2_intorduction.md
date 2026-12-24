## 1. What is Data?
    - Raw, unorganized, and unprocessed facts, numbers, or text. 
    - It has no meaning on its own.
    - Example: 104, KzRaihan, 3.85


## 2. What is Information?
    -  Data that has been processed, organized, or given context to make it meaningful and useful.

- name     | Roll | CPGA
- KzRaihan | 104  | 3.85


### Key Rule of Thump:
- Data refers to raw facts, figures, or information that has been processed, organized, and given context so that it becomes meaningful and useful for decision-making.



Real-world examples of data:
- Customer information in an e-commerce application.
- Patient records in a hospital.
- Employee information in an organization.
- Transaction records in a banking system.
- Product and sales information in a business.


## 3. What is a Database?
A database is an organized collection of data that can be stored, accessed, managed, and updated efficiently.

- A database is not just "a place to store data" — it is an organized, secure, concurrent, and reliable system for managing data at scale.


- Why do we need Database?
    - 1. Efficient data storage.
    - 2. Easy data retrieval.
    - 3. Data security and access control.
    - 4. Data consistency.
    - 5. Data sharing among multiple users.
    - 6. Backup and recovery.
    - 7. Reduced unnecessary data duplication.

- Learning databases = learning how the digital world actually stores its memory.


## 4. Types of Databases

```bash
                              DATABASES
                                  │
        ┌─────────────┬───────────┴───────────┬──────────────┐
        ▼             ▼                       ▼              ▼
   RELATIONAL      NoSQL                   HIERARCHICAL    CLOUD /
   (SQL)        (4 sub-types)              / NETWORK       DISTRIBUTED
        │             │
        ▼             ▼
   MySQL          ┌── Document ──▶ MongoDB
   PostgreSQL     ├── Key-Value ─▶ Redis
   Oracle         ├── Columnar ──▶ Cassandra
   SQL Server     └── Graph ─────▶ Neo4j

```


## 4. Table, Record, Field, Value

### 4.1: Table
- A table is a collection of related data organized into rows and columns.

```bash
Example — Students Table

student_id	name	   age	city	   CGPA
101	      Rahim Uddin	21	Dhaka	    3.9
102	      Sara Akter	23	Chittagong	3.7
103	      Tanvir Hasan	22	Sylhet	    3.8
```
### 4.2 Record (Row)
- A record is a single row in a table that represents one complete entity or entry.
```bash
Example — Students Table of 101 student id Record

student_id	name	   age	city	   CGPA
101	      Rahim Uddin	21	Dhaka	    3.9   <---- This is a Record (the record of Rahim Uddin)

- student_id
- name
- age
- city
- CGPA
- so these are the records
```

### 4.3 Value
- A value is the actual data stored in a particular cell.

```bash
Example — Students Table of 101 student Record all values

student_id	name	   age	city	   CGPA
101	      Rahim Uddin	21	Dhaka	    3.9   

- 	101, Rahim Uddin, 21, 3.9 these are the values
```

### The Hierarchy
```bash
DATABASE
  └── TABLE  (e.g., students)
        ├── RECORD / ROW      → one complete entry (one student)
        ├── FIELD / COLUMN    → one attribute (name, age, city)
        └── VALUE / CELL      → the intersection of a row and column

```

## 5. DBMS vs RDBMS

### 5.1: DBMS (Database Management System)
    - It is a Software that stores and manages data, typically in files, with no enforced relationships between data units.

    - Data is accessed one file at a time.

    - Examples: legacy file systems, Microsoft Access (partially), XML-based stores.


### 5.2: RDBMS (Relational Database Management System)
    - A DBMS built on the relational model (invented by Dr. E.F. Codd at IBM, 1970).

    - Data lives in tables, and tables are connected through keys.

    - Examples: MySQL, PostgreSQL, Oracle, SQL Server, MariaDB.

### Key Takeaway: 
**Every RDBMS is a DBMS, but not every DBMS is relational. MySQL is an RDBMS — the "R" is the entire reason we can build reliable, connected systems.**


## 6. Keys & the Primary Key 

- A key is an attribute or a combination of attributes used to identify records or establish relationships between tables.

### Types of Keys
- 1. Super Key
- 2. Candidate Key
- 3. Primary Key
- 4. Alternate Key
- 5. Foreign Key
- 6. Composite Key
- 7. Unique Key


### What is a Primary Key?
- A primary key is a column or combination of columns that uniquely identifies each record in a table.

```bash
student_id (PK)	name	department
  101	        Rahim	    CSE
  102	        Karim   	EEE
  103	        Sakib   	BBA


- Rules of a Primary Key:
    - Must contain unique values.
    - Cannot contain NULL values.
    - Each table can have only one primary key constraint.
    - A primary key can consist of one or multiple columns.
    - Ideally immutable — it should rarely/never change
```

## 7. Relations Between Two Tables & the Foreign Key

- The Problem: One Giant Table

```bash
student_name	city	 course_name	 instructor	   instructor_phone
   Rahim    	Dhaka	  SQL Mastery	  Mr. Karim	    01711...
   Sara	      Chittagong  SQL Mastery	  Mr. Karim	    01711...
   Rahim    	Dhaka	  Python Basics	  Ms. Nusrat	01822...

- Disasters waiting to happen:
    - Redundancy — Mr. Karim's phone stored repeatedly (wasted space).

    - Update anomaly — if his phone changes, we must update many rows (miss one = inconsistent data).
    
    - Delete anomaly — if Sara drops the course, we lose Mr. Karim's info entirely.
    
    - Insert anomaly — we can't add a new course until a student enrolls.
```
**The Relational Solution: Split into separate, connected tables.**

### What is a Relationship?
- A relationship describes how records in one table are associated with records in another table.

### The Three Relationship Types

```bash
┌───────────────────────────────────────────────────────────────────┐
│ 1️ ONE-TO-ONE (1:1)                                               │
│     One row in A ↔ One row in B                                   │
│     Example: person ↔ passport                                    │
│                                                                   │
│     persons                    passports                          │
│     ┌──────────┐               ┌────────────┐                     │
│     │ id (PK)  │◀───────────▶ │ person_id  │ (PK/FK)             │
│     └──────────┘               │ passport_no│                     │
│                                └────────────┘                     │
├───────────────────────────────────────────────────────────────────┤
│ 2️⃣  ONE-TO-MANY (1:N)                                             │ 
│     One row in A ↔ Many rows in B                                 │
│     Example: customer ↔ orders (one customer, many orders)        │
│                                                                   │
│     customers                  orders                             │
│     ┌──────────────┐           ┌─────────────────┐                │
│     │ customer_id  │◀─────────│ customer_id (FK)│                │
│     │    (PK)      │   1 : N   │ order_id (PK)   │                │
│     └──────────────┘           └─────────────────┘                │
├───────────────────────────────────────────────────────────────────┤
│ 3️⃣  MANY-TO-MANY (M:N)                                           │
│     Many rows in A ↔ Many rows in B                              │
│     Example: students ↔ courses                                  │
│     ⚠️ Cannot be stored directly! Solved with a JUNCTION TABLE: │
│                                                                  │
│     students        enrollments (junction)       courses         │
│     ┌────────┐      ┌───────────────────┐      ┌───────────┐     │
│     │ id(PK) │◀───▶│ student_id (FK)   │◀───▶│ id (PK)   │     │
│     └────────┘      │ course_id  (FK)   │      └───────────┘     │
│                     │ PK(student_id,    │                        │
│                     │    course_id)     │  ◀─ composite key!    │
│                     └───────────────────┘                        │
└──────────────────────────────────────────────────────────────────┘

```

### The Foreign Key (FK)
- A Foreign Key is a column in one table that references the Primary Key of another table. It is the glue that creates relationships.



## 8. Summary
```bash
Let's revise everything we learned in this chapter.

- DBMS ->  Software for managing databases

- Data ->  Raw facts and figures

- Information -> Processed meaningful data

- Database -> Organized collection of data

- Table	Data -> organized in rows and columns

- Record -> One row

- Field	-> One column or attribute

- Value -> Actual cell content

- DBMS -> General database management system

- RDBMS	-> Database system based on related tables

- Primary Key -> Uniquely identifies a record

- Foreign Key -> References a key in another table

- Relationship -> Association between tables

```
