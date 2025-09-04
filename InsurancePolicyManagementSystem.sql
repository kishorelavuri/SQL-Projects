--Database and Tables

-- Create the database
CREATE DATABASE InsuranceDB;
USE InsuranceDB;

-- Customers Table
CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    address VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Policies Table
CREATE TABLE Policies (
    policy_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_name VARCHAR(100) NOT NULL,
    policy_type VARCHAR(50),
    start_date DATE,
    end_date DATE,
    premium_amount DECIMAL(10,2),
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id) ON DELETE CASCADE
);

-- Claims Table
CREATE TABLE Claims (
    claim_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_id INT,
    claim_amount DECIMAL(10,2),
    claim_date DATE,
    status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (policy_id) REFERENCES Policies(policy_id) ON DELETE CASCADE
);



-- Data Insert

-- Insert Customers (10 customers)
INSERT INTO Customers (name, email, phone, address) VALUES
('Rahul Sharma', 'rahul.sharma@example.com', '9876543210', '12 MG Road, Bangalore'),
('Priya Reddy', 'priya.reddy@example.com', '9123456780', '45 Park Street, Hyderabad'),
('Amit Verma', 'amit.verma@example.com', '9812345678', '78 Brigade Road, Bangalore'),
('Neha Kapoor', 'neha.kapoor@example.com', '9900123456', '34 Connaught Place, Delhi'),
('Ravi Kumar', 'ravi.kumar@example.com', '9876501234', '56 Park Street, Kolkata'),
('Sanya Mehta', 'sanya.mehta@example.com', '9123009876', '23 Marine Drive, Mumbai'),
('Vikram Singh', 'vikram.singh@example.com', '9988776655', '11 Residency Road, Bangalore'),
('Anjali Sharma', 'anjali.sharma@example.com', '9876512345', '89 Anna Salai, Chennai'),
('Manish Gupta', 'manish.gupta@example.com', '9123456789', '22 M.G. Road, Pune'),
('Pooja Joshi', 'pooja.joshi@example.com', '9876509876', '44 Sector 18, Noida');

-- Insert Policies (10 policies)
INSERT INTO Policies (policy_name, policy_type, start_date, end_date, premium_amount, customer_id) VALUES
('Health Suraksha', 'Health', '2025-01-01', '2026-01-01', 5000, 1),
('Car Raksha', 'Vehicle', '2025-03-01', '2026-03-01', 7000, 2),
('Life Suraksha', 'Life', '2025-02-15', '2026-02-15', 10000, 3),
('Motor Shield', 'Vehicle', '2025-04-01', '2026-04-01', 8000, 4),
('Health Raksha', 'Health', '2025-05-01', '2026-05-01', 6000, 5),
('Travel Suraksha', 'Travel', '2025-06-01', '2026-06-01', 3000, 6),
('Life Raksha', 'Life', '2025-07-01', '2026-07-01', 12000, 7),
('Car Suraksha', 'Vehicle', '2025-08-01', '2026-08-01', 7500, 8),
('Health Plus', 'Health', '2025-09-01', '2026-09-01', 5500, 9),
('Travel Shield', 'Travel', '2025-10-01', '2026-10-01', 3500, 10);

-- Insert Claims (20 claims, 2 per customer)
INSERT INTO Claims (policy_id, claim_amount, claim_date, status) VALUES
(1, 2000, '2025-06-01', 'Pending'),
(1, 1500, '2025-07-05', 'Approved'),
(2, 500, '2025-07-15', 'Approved'),
(2, 800, '2025-08-10', 'Rejected'),
(3, 3000, '2025-06-20', 'Pending'),
(3, 2500, '2025-07-25', 'Approved'),
(4, 1200, '2025-08-05', 'Pending'),
(4, 900, '2025-09-01', 'Approved'),
(5, 1800, '2025-06-15', 'Rejected'),
(5, 2200, '2025-07-10', 'Pending'),
(6, 1000, '2025-08-15', 'Approved'),
(6, 1500, '2025-09-05', 'Pending'),
(7, 4000, '2025-07-01', 'Approved'),
(7, 3500, '2025-08-10', 'Pending'),
(8, 1300, '2025-09-15', 'Pending'),
(8, 1200, '2025-10-01', 'Approved'),
(9, 2100, '2025-06-10', 'Pending'),
(9, 2300, '2025-07-20', 'Approved'),
(10, 1600, '2025-08-25', 'Pending'),
(10, 1800, '2025-09-30', 'Approved');


-- 3.CRUD Operations


-- 3.1 Create a new customer

INSERT INTO Customers (name, email, phone, address)
VALUES ('Alice Brown', 'alice@example.com', '1122334455', '789 Pine Road');

-- 3.2 Read customer data

SELECT * FROM Customers;

-- 3.3 Update a customer

UPDATE Customers
SET phone = '9398088217'
WHERE customer_id = 1;

-- 3.4 Delete a customer

DELETE FROM Customers
WHERE customer_id = 3;



-- 4. JOIN Queries

-- 4.1  Get all policies with customer details

SELECT p.policy_id, p.policy_name, p.policy_type, c.name AS customer_name, c.email
FROM Policies p
JOIN Customers c ON p.customer_id = c.customer_id;


-- 4.2 Get claims with policy and customer info

SELECT cl.claim_id, cl.claim_amount, cl.status, p.policy_name, c.name AS customer_name
FROM Claims cl
JOIN Policies p ON cl.policy_id = p.policy_id
JOIN Customers c ON p.customer_id = c.customer_id;


-- 5. Aggregate Queries (Reports)

-- 5.1 Total number of claims

SELECT COUNT(*) AS total_claims FROM Claims;

-- 5.2 Total claims by status

SELECT status, COUNT(*) AS count
FROM Claims
GROUP BY status;


-- 5.3 Total active policies

SELECT COUNT(*) AS active_policies
FROM Policies
WHERE CURDATE() BETWEEN start_date AND end_date;


-- 5.4 Total premium collected

SELECT SUM(premium_amount) AS total_premium
FROM Policies;




