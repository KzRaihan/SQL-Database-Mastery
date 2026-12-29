/*
  - How Many Ways to Define Constraints
*/

CREATE DATABASE IF NOT EXISTS KzRaihan;
USE KzRaihan;

-- Way 1: Without Constraints to Create table
CREATE Table person
(
    Roll CHAR(4),
    Name VARCHAR(30),
    Email VARCHAR(50),
    Address VARCHAR(60)
);


-- Way 2 CREATE Table with Constraints
CREATE Table Person
(
    Roll CHAR(4) PRIMARY KEY,
    Name VARCHAR(30) NOT NULL,
    Email VARCHAR(50) UNIQUE,
    Address VARCHAR(60),
    Age INT CHECK(Age>18)
);

-- Way 3: CREATE Table with Constraints
CREATE TABLE Employee
(
    Roll CHAR(4),
    Name VARCHAR(30) NOT NULL,
    Email VARCHAR(50),
    Address VARCHAR(60),
    Age INT,

    PRIMARY KEY(Roll),
    UNIQUE(Email),
    CHECK(Age >= 18)
);

-- show tables
show tables;

-- Way 3: CREATE Table with Constraints
CREATE TABLE Employee1
(
    Roll CHAR(4),
    Name VARCHAR(30) NOT NULL,
    Email VARCHAR(50),
    Address VARCHAR(60),
    Age INT,

    Constraint pk_rule PRIMARY KEY(Roll),
    Constraint unique_rule UNIQUE(Email),
    Constraint checking_age CHECK(Age >= 18)
);

-- Way 4: CREATE TABLE with constraints 
CREATE TABLE Library
(
    BookName VARCHAR(50),
    ROll CHAR(4),

    PRIMARY KEY(BookName),

    -- set foreign key
    FOREIGN KEY(Roll) REFERENCES Employee1(Roll)
);
