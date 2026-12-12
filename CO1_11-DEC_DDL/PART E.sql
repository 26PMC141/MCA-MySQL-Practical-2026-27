/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Extended DDL Assignment
Topic        : Integrated Challenge
Purpose      : Managing the Library Database
Author       : Navaneeth A
Date         : 11-12-2026
--------------------------------------------------
*/

USE library_db;

#Q19
-- 19.1 List all tables
SHOW TABLES;

-- 19.2 Display the structure of book and member
DESCRIBE book;
DESCRIBE members;

-- 19.3 Create an index on book title
CREATE INDEX idx_book_title ON book(title);

-- 19.4 Add publisher column
ALTER TABLE book
ADD COLUMN publisher VARCHAR(80);

-- 19.5 Rename publisher to publisher_name
ALTER TABLE book
RENAME COLUMN publisher TO publisher_name;

-- 19.6 Display final structure
DESCRIBE book;

#Q20
TRUNCATE TABLE book;
SELECT COUNT(*) FROM book;

/*
-- Output: 0
TRUNCATE removes the records while retaining the table's structure and resets the AUTO_INCREMENT counter to 1. 
It is better than DELETE here because it is usually faster and doesn't require a AUTO_INCREMENT reset.
*/

/*
#Q21
ALTER TABLE retains the existing data while changing the schema of the table
It does not needlessly drop existing indexes, constraints, and references.
Using DROP TABLE is fine to drop and create a table again if we are dealing with temporary or 
test tables containing no critical data.
*/