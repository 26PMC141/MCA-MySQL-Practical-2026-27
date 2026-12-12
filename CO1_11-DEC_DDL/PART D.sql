/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Extended DDL Assignment
Topic        : DROP TABLE
Purpose      : Dropping Tables
Author       : Navaneeth A
Date         : 11-12-2026
--------------------------------------------------
*/

#Q16
CREATE TABLE temp_test (
    id INT PRIMARY KEY,
    note VARCHAR(50)
);

INSERT INTO temp_test VALUES (1, 'Temporary test');

DROP TABLE temp_test;

SHOW TABLES;

#Q17
DROP TABLE IF EXISTS department_copy;
SHOW TABLES;
-- IF EXISTS checks if the table already exists, if it does the statement will function

/*
#Q18
DROP TABLE department; command will fail because there exists rows referencing it via the foreign key in student table.
To safetly remove it, we have to remove the student or dependent tables first, this will promptly allow to remove
department table safely without any error.
*/
