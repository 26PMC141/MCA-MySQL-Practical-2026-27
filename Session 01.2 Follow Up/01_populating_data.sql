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