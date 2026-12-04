/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : Session 01 - Follow up
Topic        : Managing and Querying the College Database
Purpose      : Part C: Altering Table Structure
Author       : Navaneeth A
Date         : 04-12-2026
--------------------------------------------------
*/

-- Using db
use college_db;


-- Adding a new column
ALTER TABLE student 
ADD phone_number VARCHAR(15);
-- Displaying output 
SELECT * FROM student;


-- Modifying a column
ALTER TABLE student 
MODIFY student_name VARCHAR(100);
-- Displaying output 
SELECT * FROM student;


-- Dropping a column
ALTER TABLE department 
DROP COLUMN building;
-- Display output 
SELECT * FROM department;