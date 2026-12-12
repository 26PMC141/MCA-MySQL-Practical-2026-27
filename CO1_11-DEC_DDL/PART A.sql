/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Extended DDL Assignment
Topic        : CREATE INDEX
Purpose      : Creating and Managing Indexes
Author       : Navaneeth A
Date         : 11-12-2026
--------------------------------------------------
*/

USE college_db;

-- Q1
CREATE INDEX idx_student_name
ON student(student_name);

SHOW INDEX FROM student;


-- Q2
CREATE UNIQUE INDEX idx_course_code
ON course(course_code);

SHOW INDEX FROM course;

INSERT INTO course (course_name, course_code, course_duration, course_fee)
VALUES
('Python Programming', '101', 6, 5000),
('Java Programming', '101', 6, 6000);

-- Error: Duplicate key name 'idx_course_code'
-- A unique index doesn't accept duplicate values

#Q3
CREATE INDEX idx_dept_status
ON student(department_id, status);

SHOW INDEX FROM student;

SELECT * FROM student
WHERE department_id = 1 AND status = 'Active';

#Q4
DROP INDEX idx_student_name ON student;
SHOW INDEX FROM student;

/*
#Q5
A PRIMARY KEY does not allow null values and helps to uniquely identify each rows in a table whilst,
UNIQUE index allows null values and accepts only unique entries.