-- Schema

CREATE DATABASE HospitalDB;
USE HospitalDB;

-- Patients
CREATE TABLE Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    phone VARCHAR(15),
    address VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Doctors
CREATE TABLE Doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    specialty VARCHAR(50),
    phone VARCHAR(15),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Appointments
CREATE TABLE Appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    appointment_time TIME,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

-- Treatments
CREATE TABLE Treatments (
    treatment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT,
    treatment_desc VARCHAR(255),
    cost DECIMAL(10,2),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

-- Billing
CREATE TABLE Billing (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    treatment_id INT,
    total_amount DECIMAL(10,2),
    payment_status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (treatment_id) REFERENCES Treatments(treatment_id)
);


-- 2 Data

-- Patients
INSERT INTO Patients (name, age, phone, address) VALUES
('Rahul Sharma', 30, '9876543210', '12 MG Road, Bangalore'),
('Priya Reddy', 28, '9123456780', '45 Park Street, Hyderabad'),
('Amit Verma', 40, '9812345678', '78 Brigade Road, Bangalore'),
('Neha Kapoor', 35, '9900123456', '34 Connaught Place, Delhi'),
('Ravi Kumar', 50, '9876501234', '56 Park Street, Kolkata'),
('Sanya Mehta', 32, '9123009876', '23 Marine Drive, Mumbai'),
('Vikram Singh', 45, '9988776655', '11 Residency Road, Bangalore'),
('Anjali Sharma', 29, '9876512345', '89 Anna Salai, Chennai'),
('Manish Gupta', 38, '9123456789', '22 M.G. Road, Pune'),
('Pooja Joshi', 26, '9876509876', '44 Sector 18, Noida'),
('Rohan Iyer', 31, '9811223344', '12 MG Road, Chennai'),
('Sneha Jain', 27, '9877712345', '45 Park Street, Hyderabad'),
('Karan Patel', 36, '9988001122', '78 Brigade Road, Ahmedabad'),
('Divya Nair', 33, '9876541122', '23 Marine Drive, Kerala'),
('Aditya Rao', 42, '9123450011', '11 Residency Road, Bangalore'),
('Tanya Singh', 30, '9876540099', '89 Anna Salai, Delhi'),
('Harsh Verma', 48, '9812340099', '22 M.G. Road, Mumbai'),
('Isha Mehta', 29, '9988770011', '44 Sector 18, Pune'),
('Vineet Kapoor', 37, '9876500012', '12 MG Road, Bangalore'),
('Megha Sharma', 25, '9123450012', '45 Park Street, Hyderabad');

-- Doctors

INSERT INTO Doctors (name, specialty, phone) VALUES
('Dr. Arjun Singh','Cardiologist','9876501111'),
('Dr. Priya Verma','Neurologist','9123401111'),
('Dr. Rohit Kapoor','Orthopedic','9812301111'),
('Dr. Ananya Mehta','Dermatologist','9900101111'),
('Dr. Vikram Rao','ENT','9876502222'),
('Dr. Sneha Sharma','Pediatrician','9123002222'),
('Dr. Manish Kumar','General Physician','9988702222'),
('Dr. Tanya Joshi','Gynecologist','9876512222'),
('Dr. Rohan Iyer','Surgeon','9123452222'),
('Dr. Neha Patel','Cardiologist','9876503333'),
('Dr. Aditya Nair','Neurologist','9811223333'),
('Dr. Sanya Kapoor','Orthopedic','9877713333'),
('Dr. Karan Mehta','Dermatologist','9988003333'),
('Dr. Divya Singh','ENT','9876543333'),
('Dr. Rahul Verma','Pediatrician','9123454444'),
('Dr. Pooja Sharma','General Physician','9876544444'),
('Dr. Vineet Rao','Gynecologist','9812344444'),
('Dr. Megha Kapoor','Surgeon','9988774444'),
('Dr. Harsh Mehta','Cardiologist','9876505555'),
('Dr. Isha Patel','Neurologist','9123455555');

-- Appointments
INSERT INTO Appointments (patient_id, doctor_id, appointment_date, appointment_time) VALUES
(1,1,'2025-09-01','09:00:00'),
(2,2,'2025-09-01','10:00:00'),
(3,3,'2025-09-01','11:00:00'),
(4,4,'2025-09-01','12:00:00'),
(5,5,'2025-09-02','09:00:00'),
(6,6,'2025-09-02','10:00:00'),
(7,7,'2025-09-02','11:00:00'),
(8,8,'2025-09-02','12:00:00'),
(9,9,'2025-09-03','09:00:00'),
(10,10,'2025-09-03','10:00:00'),
(11,11,'2025-09-03','11:00:00'),
(12,12,'2025-09-03','12:00:00'),
(13,13,'2025-09-04','09:00:00'),
(14,14,'2025-09-04','10:00:00'),
(15,15,'2025-09-04','11:00:00'),
(16,16,'2025-09-04','12:00:00'),
(17,17,'2025-09-05','09:00:00'),
(18,18,'2025-09-05','10:00:00'),
(19,19,'2025-09-05','11:00:00'),
(20,20,'2025-09-05','12:00:00');

-- Treatments

INSERT INTO Treatments (appointment_id, treatment_desc, cost) VALUES
(1,'ECG & Consultation',1200.00),
(2,'MRI Scan',3500.00),
(3,'Fracture Treatment',5000.00),
(4,'Skin Allergy Treatment',1500.00),
(5,'ENT Checkup',1000.00),
(6,'Vaccination',800.00),
(7,'General Checkup',600.00),
(8,'Prenatal Checkup',1200.00),
(9,'Surgery Consultation',2500.00),
(10,'Cardiology Checkup',2000.00),
(11,'Neurology Consultation',3000.00),
(12,'Physiotherapy',1000.00),
(13,'Dermatology Treatment',1500.00),
(14,'ENT Treatment',1200.00),
(15,'Pediatric Consultation',800.00),
(16,'General Physician',700.00),
(17,'Gynecological Checkup',1300.00),
(18,'Surgery Prep',5000.00),
(19,'Heart Surgery Consultation',3500.00),
(20,'Neurology Test',2000.00);


-- Billing

INSERT INTO Billing (treatment_id, total_amount, payment_status) VALUES
(1,1200.00,'Paid'),
(2,3500.00,'Pending'),
(3,5000.00,'Paid'),
(4,1500.00,'Paid'),
(5,1000.00,'Pending'),
(6,800.00,'Paid'),
(7,600.00,'Paid'),
(8,1200.00,'Pending'),
(9,2500.00,'Paid'),
(10,2000.00,'Paid'),
(11,3000.00,'Pending'),
(12,1000.00,'Paid'),
(13,1500.00,'Paid'),
(14,1200.00,'Pending'),
(15,800.00,'Paid'),
(16,700.00,'Paid'),
(17,1300.00,'Pending'),
(18,5000.00,'Paid'),
(19,3500.00,'Paid'),
(20,2000.00,'Pending');




-- queries

-- 1. Daily Appointments
-- Show number of appointments per doctor for today

SELECT d.name AS doctor_name, COUNT(a.appointment_id) AS total_appointments
FROM Appointments a
JOIN Doctors d ON a.doctor_id = d.doctor_id
WHERE a.appointment_date = CURDATE()
GROUP BY d.name;


-- 2.Patients Per Doctor

-- Count total patients per doctor
SELECT d.name AS doctor_name, COUNT(DISTINCT a.patient_id) AS total_patients
FROM Appointments a
JOIN Doctors d ON a.doctor_id = d.doctor_id
GROUP BY d.name
ORDER BY total_patients DESC;

3.Revenue Per Doctor

-- Total revenue generated by each doctor
SELECT d.name AS doctor_name, SUM(t.cost) AS total_revenue
FROM Treatments t
JOIN Appointments a ON t.appointment_id = a.appointment_id
JOIN Doctors d ON a.doctor_id = d.doctor_id
GROUP BY d.name
ORDER BY total_revenue DESC;

-- 4. Pending and Paid Bills

-- Show total pending and paid bills
SELECT payment_status, COUNT(bill_id) AS total_bills, SUM(total_amount) AS total_amount
FROM Billing
GROUP BY payment_status;



--VIEW

-- View for Daily Revenue

-- Daily revenue per doctor
CREATE VIEW DailyRevenue AS
SELECT d.name AS doctor_name, a.appointment_date, SUM(t.cost) AS daily_revenue
FROM Treatments t
JOIN Appointments a ON t.appointment_id = a.appointment_id
JOIN Doctors d ON a.doctor_id = d.doctor_id
GROUP BY d.name, a.appointment_date;

-- usage
SELECT * FROM DailyRevenue
WHERE appointment_date = CURDATE();


