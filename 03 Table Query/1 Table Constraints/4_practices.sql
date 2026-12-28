-- Topic: Composite Primary key

CREATE DATABASE IF NOT EXISTS KzRaihan;
USE KzRaihan;

-- DROP
-- DROP TABLE Course;

-- CREATE Table
CREATE TABLE IF NOT EXISTS Course
(
    CourseName VARCHAR(20),
    University VARCHAR(20),
    Credit INT NOT NULL,

    PRIMARY KEY(CourseName, University)
);

-- show table
SELECT * FROM Course;

-- Insert values
INSERT INTO course
    (CourseName, University, Credit)
VALUES
    ("Data Science", "BUET", 3),
    ("AI/ML", "DU", 3),
    ("Data Science", "DU", 3);
