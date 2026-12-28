CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

CREATE TABLE Marks (
    Roll INT PRIMARY KEY AUTO_INCREMENT,
    CSE_Marks INT NOT NULL,
    Math_Marks INT NOT NULL
);

INSERT INTO Marks(CSE_Marks, Math_Marks)
VALUES
    (100, 90),
    (89, 94),
    (100, 95),
    (90, 93),
    (100, 92);

SELECT * 
FROM Marks

-- Calculate the total Marks of Id 1 
SELECt CSE_Marks + Math_Marks, CSE_Marks-Math_Marks
FROM Marks
WHERE Roll = 1

-- Calculate the total Marks of all student
SELECT CSE_Marks + Math_Marks
FROM Marks
