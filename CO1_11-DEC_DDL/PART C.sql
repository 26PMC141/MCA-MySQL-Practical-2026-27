/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Extended DDL Assignment
Topic        : TRUNCATE TABLE
Purpose      : Removing Records from Existing Tables
Author       : Navaneeth A
Date         : 11-12-2026
--------------------------------------------------
*/

USE college_db;

#Q13
CREATE TABLE department_copy AS
SELECT * FROM department;

INSERT INTO department_copy
(department_id, department_name, building)
VALUES
(101, 'Finance', 'Block A'),
(102, 'Marketing', 'Block B'),
(103, 'Administration', 'Block C');

TRUNCATE TABLE department_copy;

SELECT COUNT(*) FROM department_copy;

/*
#14
TRUNCATE is faster because it removes all rows at once where, DELETE is slower large tables because rows are deleted individually
TRUNCATE doesn't support WHERE clause, DELETE supports WHERE clause to delete selected rows
TRUNCATE resets AUTO_INCREMENT in MySQL, DELETE doen't reset AUTO_INCREMENT automatically
TRUNCARE cause implicit commits and cannot normally be rolled back, where as DELETE can be rolled back when used with a transaction engine
*/

#Q15
TRUNCATE TABLE department;

-- Error: Cannot truncate a table referenced in a foreign key constraint (`college_db`.`student`, CONSTRAINT `student_ibfk_1`)
-- SQL doesn't allow TRUNCATE on a table referenced by a FOREIGN KEY
-- Workaround: Delete the students linked to that department first, then delete the department. This avoids the foreign key error.

