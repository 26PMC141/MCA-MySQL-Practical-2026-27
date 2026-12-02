/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : MySQL Lab Manual – Session 1
Topic        : Records entry
Purpose      : Insert Records into tables department and student
Author       : Navaneeth A
Date         : 02-12-2026
--------------------------------------------------
*/

INSERT INTO department
(department_id,department_name, building)
VALUES
(101,'Computer Applications', 'Block A'),
(102,'Commerce', 'Block B');

SELECT * FROM department;

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Arun Kumar', 'arun@gmail.com', 21, '2026-06-01', 1);

