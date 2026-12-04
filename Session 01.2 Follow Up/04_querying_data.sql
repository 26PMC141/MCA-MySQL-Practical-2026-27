/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : Session 01 - Follow up
Topic        : Managing and Querying the College Database
Purpose      : Part D: Querying Data
Author       : Navaneeth A
Date         : 04-12-2026
--------------------------------------------------
*/

-- Using db
use college_db;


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