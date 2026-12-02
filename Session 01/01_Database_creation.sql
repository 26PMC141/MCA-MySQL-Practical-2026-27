/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : MySQL Lab Manual – Session 1
Topic        : Database Creation
Purpose      : Creates a database named college_db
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