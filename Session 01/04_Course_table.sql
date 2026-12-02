/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : MySQL Lab Manual – Session 1
Topic        : Table Creation
Purpose      : Creates a Course table

Constraints used:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. DEFAULT
6. DECIMAL
7. CHECK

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

-- Creating a course table
CREATE TABLE course
(
	course_ID INT PRIMARY KEY AUTO_INCREMENT,
    
    course_name VARCHAR(50) NOT NULL,
    
    course_code INT UNIQUE,
    
    course_duration INT CHECK (course_duration>0),
    
    course_fee DECIMAL(10, 2) CHECK (course_fee >= 0),
    
    course_status VARCHAR(10) DEFAULT 'ACTIVE'
);

-- Shows the created table's structure
DESCRIBE course;
