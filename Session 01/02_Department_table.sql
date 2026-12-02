/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : MySQL Lab Manual – Session 1
Topic        : Table Creation
Purpose      : Create a Department table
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

-- Creating a table department
CREATE TABLE IF NOT EXISTS department
(
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    building VARCHAR(50) DEFAULT 'Main Block'
);

-- Shows the created table's structure
SHOW TABLES;
DESCRIBE department;



