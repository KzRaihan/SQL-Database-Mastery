/* 
	Step 1: Create a Database name: KzRaihan
*/
CREATE database KzRaihan;

/* 
	Step 2: Create a table inside KzRaihan Database
    where the table name Student 
*/

USE KzRaihan;
CREATE table Student(
	Roll CHAR(4) primary key,
    Name VARCHAR(50),
    Marks DOUBLE
);

/* 
For this Student table 
	- Fields : Roll, Name, Marks
    - Data types: CHAR, VARCHAR, DOUBLE
    - constraints: 4, 50
*/


/* 
	Step 3: Delete the Student table. 
*/
DROP table Student;


/* 
	Step 4: Inside the data (values) in Student table. 
*/

INSERT INTO Student(Roll, Name, Marks)
	values(1, "KzRaihan", 95);

/* 
	Step 5: Show all values
*/
SELECT * From kzraihan.student;

/* 
	Step 6: Inside the data (values) in Student table. 
*/
INSERT INTO Student
	(Roll, Name, Marks)
values
	(2, "Raihan", 90);

/* 
	Step 7: Update the data (values) in Student table. 
    Name field
    Raihan -- Roshni 
*/
-- OFF (0) the safe mode
SET SQL_SAFE_UPDATES = 0;

UPDATE Student
	SET Name="Roshni"
    WHERE Roll = 2;

-- ON (1) the safe mode
SET SQL_SAFE_UPDATES = 1;


/* 
	Step 8: Delete the data (values) in Student table. 
    value field 
		- Roll: 2 
*/

-- OFF (0) the safe mode
SET SQL_SAFE_UPDATES = 0;

-- Delete specific data
DELETE From Student
	WHERE Roll= 2;


-- Delete all entry inside table
DELETE FROM Student;

-- ON (1) the safe mode
SET SQL_SAFE_UPDATES = 1;