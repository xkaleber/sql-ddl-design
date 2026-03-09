-- This is the medical center database schema. It includes tables for doctors, visits, patients, diseases and diagnoses.

DROP DATABASE IF EXISTS medical_center;

CREATE DATABASE medical_center;

\c medical_center

-- Doctors table
CREATE TABLE doctors (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    specialty VARCHAR(255) NOT NULL
);

-- Patients table
CREATE TABLE patients (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    birthday DATE NOT NULL
);

-- Diseases table
CREATE TABLE diseases (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT
);

-- Visits table
CREATE TABLE visits (
    id SERIAL PRIMARY KEY,
    doctor_id INTEGER,
    patient_id INTEGER,
    date DATE NOT NULL,
    FOREIGN KEY (doctor_id) REFERENCES doctors(id),
    FOREIGN KEY (patient_id) REFERENCES patients(id)
);

-- Diagnoses table
CREATE TABLE diagnoses (
    id SERIAL PRIMARY KEY,
    visit_id INTEGER,
    disease_id INTEGER,
    notes TEXT,
    FOREIGN KEY (visit_id) REFERENCES visits(id),
    FOREIGN KEY (disease_id) REFERENCES diseases(id)
);

-- Insert some sample data into the doctors table
INSERT INTO doctors (name, specialty) VALUES ('Dr. Smith', 'Cardiology');
INSERT INTO doctors (name, specialty) VALUES ('Dr. Johnson', 'Neurology');

-- Insert some sample data into the patients table
INSERT INTO patients (name, birthday) VALUES ('Alice Brown', '1980-05-15');
INSERT INTO patients (name, birthday) VALUES ('Bob Green', '1990-10-20');

-- Insert some sample data into the diseases table
INSERT INTO diseases (name, description) VALUES ('Hypertension', 'A condition in which the blood pressure in the arteries is persistently elevated.');
INSERT INTO diseases (name, description) VALUES ('Migraine', 'A neurological condition that can cause multiple symptoms, including intense headaches.');

-- Insert some sample data into the visits table
INSERT INTO visits (doctor_id, patient_id, date) VALUES (1, 1, '2024-01-10');
INSERT INTO visits (doctor_id, patient_id, date) VALUES (2, 2, '2024-02-20');

-- Insert some sample data into the diagnoses table
INSERT INTO diagnoses (visit_id, disease_id, notes) VALUES (1, 1, 'Patient has high blood pressure and needs to monitor it regularly.');
INSERT INTO diagnoses (visit_id, disease_id, notes) VALUES (2, 2, 'Patient experiences frequent migraines and should consider lifestyle changes to reduce triggers.');
