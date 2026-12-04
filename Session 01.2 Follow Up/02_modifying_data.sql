/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : Session 01 - Follow up
Topic        : Managing and Querying the College Database
Purpose      : Part B: Modifying Data (UPDATE & DELETE)
Author       : Navaneeth A
Date         : 04-12-2026
--------------------------------------------------
*/

-- Using db
USE college_db;

-- Updating a single record
UPDATE student
SET department_id = 2
WHERE student_name = 'Arun Kumar';
-- Displaying Output
SELECT * FROM student WHERE student_name = 'Arun Kumar';


-- Updating multiple records
UPDATE course
SET course_fee = course_fee * 1.10;
-- Displaying Output
SELECT * FROM course;


-- Delete a record
DELETE FROM student
WHERE student_name = 'Amit Singh';
-- Displaying Output
SELECT * FROM student;


-- Safe delete pratice
DELETE FROM department
WHERE department_id = 3;
-- Displaying Output
SELECT * FROM department

