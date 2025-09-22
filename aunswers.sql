-- 1. Create the database
CREATE DATABASE ClinicBookingDB;
USE ClinicBookingDB;

-- 2. Create Specialty table
CREATE TABLE Specialty (
    specialty_id INT AUTO_INCREMENT PRIMARY KEY,
    specialty_name VARCHAR(100) NOT NULL UNIQUE
);

-- 3. Create Patient table
CREATE TABLE Patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255)
);

-- 4. Create Doctor table
CREATE TABLE Doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    specialty_id INT NOT NULL,
    FOREIGN KEY (specialty_id) REFERENCES Specialty(specialty_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 5. Create Room table
CREATE TABLE Room (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) NOT NULL UNIQUE,
    floor INT NOT NULL
);

-- 6. Create Appointment table
CREATE TABLE Appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    room_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status ENUM('scheduled', 'completed', 'cancelled') NOT NULL DEFAULT 'scheduled',
    CONSTRAINT fk_patient FOREIGN KEY (patient_id) REFERENCES Patient(patient_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_doctor FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_room FOREIGN KEY (room_id) REFERENCES Room(room_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,
    -- Prevent double-booking: one doctor can only have one appointment at a time
    UNIQUE (doctor_id, appointment_date, appointment_time),
    -- Prevent double-booking: one room can only be occupied once at a time
    UNIQUE (room_id, appointment_date, appointment_time)
);
