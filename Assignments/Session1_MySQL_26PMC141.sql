/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : MySQL Lab Manual – Session 1
Topic        : Assignment
Purpose      : Creates a database named library_db and create two tables named BOOK and MEMBER under it.
Author       : Navaneeth A
Date         : 02-12-2026
--------------------------------------------------
*/

-- Creates a db named library_db
CREATE DATABASE IF NOT EXISTS library_db;

-- Using the created db
USE library_db;

-- Confirms the selected database
SELECT DATABASE();

-- Creating tables BOOK & MEMBER
CREATE TABLE book
(
	book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    isbn VARCHAR(10) UNIQUE,
    price DECIMAL(10,2) CHECK (price>0),
    publication_year SMALLINT CHECK (publication_year>=1900)
);

CREATE TABLE members
(
	member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    membership_type VARCHAR(10) DEFAULT 'Normal',
    age INT CHECK (age>=18)
);

-- Shows the created table's structure
SHOW TABLES;
DESCRIBE book;
DESCRIBE members;

    
    
