/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : MySQL Lab Manual – Session 1
Topic        : Table Creation
Purpose      : Creates a Department table to maintain college department information.
Constraints used:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. DEFAULT

Author       : Navaneeth A
Date         : 02-12-2026
--------------------------------------------------
*/

-- Creates a db named college_db
CREATE DATABASE IF NOT EXISTS college_db;

-- Using the created db
USE college_db;

-- Confirms the selected database
SELECT DATABASE();

-- Creating a table student
CREATE TABLE student
(
    student_id INT PRIMARY KEY AUTO_INCREMENT,

    student_name VARCHAR(60) NOT NULL,

    email VARCHAR(100) UNIQUE NOT NULL,

    age INT CHECK (age >= 18),

    admission_date DATE NOT NULL,

    status VARCHAR(20) DEFAULT 'Active',

    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);

-- Shows the created table's structure
SHOW TABLES;
DESCRIBE department;
