/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Session 02
Topic        : Database Design and Implementation
Purpose      : Designing a Database for "CityCare Hospital"
Author       : Navaneeth A
Date         : 6-12-2026
--------------------------------------------------
*/
-- STEP 1
-- Creates a db
CREATE DATABASE citycare_db;

-- Using the created db
USE citycare_db;

-- Create a table department
CREATE TABLE department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
);


-- STEP 2 & 3:
-- Creating tables
CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    registration_no VARCHAR(50) NOT NULL UNIQUE,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES department(department_id)
);

CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL CHECK (blood_group IN ('A+','A-','B+','B-','AB+','AB-','O+','O-'))  
);

CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_date DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled' CHECK (status IN ('Scheduled','Completed','Cancelled')),
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
);

-- STEP 4: 
-- Shows the created table's structure
SHOW TABLES;

DESCRIBE department;
DESCRIBE doctor;
DESCRIBE patient;
DESCRIBE appointment;


-- STEP 5
-- Populating tables
INSERT INTO department (department_name, floor_number)
VALUES
('Neurology', 4),
('Dermatology', 2),
('ENT', 3);


INSERT INTO doctor
(registration_no, doctor_name, specialization, email, department_id)
VALUES
('MCI-2001', 'Dr. Rahul Menon', 'Neurologist',
 'rahul.menon@citycare.com', 1),
('MCI-2002', 'Dr. Priya Sharma', 'Dermatologist',
 'priya.sharma@citycare.com', 2),
('MCI-2003', 'Dr. Arjun Thomas', 'ENT Specialist',
 'arjun.thomas@citycare.com', 3);


INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Meera Nair', '1995-08-21', '9876543220', 'AB+'),
('Kiran Das', '1988-03-17', '9876543221', 'O-'),
('Sarah Joseph', '2002-12-05', '9876543222', 'A+');


INSERT INTO appointment
(appointment_date, status, doctor_id, patient_id)
VALUES
('2026-12-15 11:00:00', 'Scheduled', 1, 1),
('2026-12-16 15:30:00', 'Completed', 2, 2),
('2026-12-17 09:45:00', DEFAULT, 3, 3);

-- STEP 6
-- TEST 1: Invalid Department ID
INSERT INTO doctor
(registration_no, doctor_name, specialization, email, department_id)
VALUES
('MCI-2004', 'Dr. Test One', 'Surgeon',
 'test1@citycare.com', 99);
-- Expected Error: Foreign key constraint fails.
-- Reason: Department ID 99 does not exist.

-- TEST 2: Invalid Blood Group
INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Test Patient', '1998-04-10', '9876543230', 'C+');
-- Expected Error: CHECK constraint fails.
-- Reason: C+ is not a valid blood group.


-- TEST 3: Duplicate Phone Number
INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Duplicate Patient', '1997-06-15', '9876543220', 'B+');
-- Expected Error: Duplicate entry for phone_number.
-- Reason: The phone number already belongs to another patient.


-- TEST 4: Doctor Name Missing
INSERT INTO doctor
(registration_no, specialization, email, department_id)
VALUES
('MCI-2005', 'General Physician',
 'test2@citycare.com', 1);
-- Expected Error: Field 'doctor_name' doesn't have a default value.
-- Reason: doctor_name is defined as NOT NULL.
