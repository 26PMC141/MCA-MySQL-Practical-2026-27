/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : Session 01 - Follow up
Topic        : Managing and Querying the College Database
Purpose      : Part A: Populating the Database
Author       : Navaneeth A
Date         : 04-12-2026
--------------------------------------------------
*/

-- Using db
USE college_db;


-- PART A
-- Populating tables
INSERT INTO department (department_name, building) 
VALUES 
('Science', 'Block C'),
('Arts', 'Block D');


INSERT INTO student (student_name, email, age, admission_date, department_id) 
VALUES 
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 101),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 102),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 101),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 103);


INSERT INTO course (course_ID, course_name, course_code, course_duration, course_fee, course_status) 
VALUES 
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');

-- Displaying Output
SELECT * FROM student;
SELECT * FROM department;
SELECT * FROM course


-- PART B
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



-- PART C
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



-- PART D
-- Basic filtering using AND/OR
SELECT * FROM student 
WHERE age >= 20 AND department_id = 1;


-- Pattern matching using LIKE
SELECT * FROM student 
WHERE email LIKE '%@gmail.com';


-- Using ORDER BY to sort
SELECT * FROM student 
ORDER BY admission_date DESC;


-- Using Aggregation function (COUNT, AVG)
SELECT COUNT(*) AS total_students 
FROM student;

SELECT AVG(age) AS average_age 
FROM student;


-- Grouping data using (GROUP BY)
SELECT department_id, COUNT(*) AS student_count 
FROM student 
GROUP BY department_id;


-- Joining tables ussing (INNER JOIN)
SELECT s.student_name, s.email, d.department_name 
FROM student s 
INNER JOIN department d ON s.department_id = d.department_id;