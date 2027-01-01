create database hospital_management;
use hospital_management;

--- patient tables--

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    city VARCHAR(50)
);

--- doctors table --

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    department VARCHAR(50)
);

--- admissions tables--

CREATE TABLE Admissions (
    admission_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    admission_date DATE,
    discharge_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

--- treatments table--

CREATE TABLE Treatments (
    treatment_id INT PRIMARY KEY,
    patient_id INT,
    treatment_name VARCHAR(100),
    treatment_cost DECIMAL(10,2),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

--- billing table--

CREATE TABLE Billing (
    bill_id INT PRIMARY KEY,
    patient_id INT,
    total_amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

INSERT INTO Patients VALUES
(1,'Anu',25,'Female','Kochi'),
(2,'Rahul',35,'Male','Kozhikode'),
(3,'Meera',45,'Female','Kollam'),
(4,'Arun',30,'Male','Palakkad'),
(5,'Diya',22,'Female','Thrissur'),
(6,'Vishnu',50,'Male','Kochi'),
(7,'Sneha',40,'Female','Kozhikode'),
(8,'Akhil',28,'Male','Kollam'),
(9,'Neha',55,'Female','Palakkad'),
(10,'Nikhil',32,'Male','Thrissur');

INSERT INTO Doctors VALUES
(101,'Dr. Kumar','Cardiology'),
(102,'Dr. Priya','Neurology'),
(103,'Dr. Arun','Orthopedics'),
(104,'Dr. Meera','Dermatology'),
(105,'Dr. Rahul','General Medicine');

INSERT INTO Admissions VALUES
(201,1,101,'2026-01-05','2026-01-10'),
(202,2,102,'2026-01-08','2026-01-12'),
(203,3,103,'2026-02-01','2026-02-06'),
(204,4,101,'2026-02-10','2026-02-15'),
(205,5,104,'2026-03-02','2026-03-05'),
(206,6,105,'2026-03-10','2026-03-15'),
(207,7,102,'2026-04-01','2026-04-07'),
(208,8,103,'2026-04-10','2026-04-14'),
(209,9,104,'2026-05-01','2026-05-05'),
(210,10,105,'2026-05-10','2026-05-13');

INSERT INTO Treatments VALUES
(301,1,'Heart Checkup',5000),
(302,2,'Brain Scan',8000),
(303,3,'Bone Treatment',6000),
(304,4,'Heart Checkup',5000),
(305,5,'Skin Treatment',3000),
(306,6,'General Checkup',2000),
(307,7,'Brain Scan',8000),
(308,8,'Bone Treatment',6000),
(309,9,'Skin Treatment',3000),
(310,10,'General Checkup',2000);

INSERT INTO Billing VALUES
(401,1,5000,'Paid'),
(402,2,8000,'Paid'),
(403,3,6000,'Pending'),
(404,4,5000,'Paid'),
(405,5,3000,'Paid'),
(406,6,2000,'Pending'),
(407,7,8000,'Paid'),
(408,8,6000,'Paid'),
(409,9,3000,'Pending'),
(410,10,2000,'Paid');

SELECT * FROM Patients;

SELECT * FROM Doctors;

SELECT * FROM Admissions;

SELECT * FROM Treatments;

SELECT * FROM Billing;

SELECT COUNT(*) AS Total_Patients
FROM Patients;

SELECT gender, COUNT(*) AS Patient_Count
FROM Patients
GROUP BY gender;

SELECT AVG(age) AS Average_Age #average patient age
FROM Patients;

SELECT *  #find  oldest patient
FROM Patients
ORDER BY age DESC
LIMIT 1;

SELECT d.department, #department wise patient count
COUNT(a.patient_id) AS Total_Patients
FROM Doctors d
JOIN Admissions a
ON d.doctor_id = a.doctor_id
GROUP BY d.department;

SELECT d.doctor_name,#doctor wise patient count
COUNT(a.patient_id) AS Total_Patients
FROM Doctors d
JOIN Admissions a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_name;

SELECT SUM(treatment_cost) AS Total_Treatment_Cost #total treatment cost
FROM Treatments;

SELECT * #find total expensive treatment
FROM Treatments
ORDER BY treatment_cost DESC
LIMIT 1;

SELECT SUM(total_amount) AS Total_Billing #find total hospital billing amount
FROM Billing;

SELECT SUM(total_amount) AS Pending_Amount
FROM Billing
WHERE payment_status = 'Pending';

SELECT payment_status,
COUNT(*) AS Total_Bills
FROM Billing
GROUP BY payment_status;

SELECT city,
COUNT(*) AS Total_Patients
FROM Patients
GROUP BY city
ORDER BY Total_Patients DESC;

SELECT MONTH(admission_date) AS Month_Number,
COUNT(*) AS Total_Admissions
FROM Admissions
GROUP BY MONTH(admission_date)
ORDER BY Month_Number;

SELECT p.patient_name,
t.treatment_name,
t.treatment_cost
FROM Patients p
JOIN Treatments t
ON p.patient_id = t.patient_id;

SELECT patient_name, age
FROM Patients
WHERE age > (
    SELECT AVG(age)
    FROM Patients
);

SELECT MAX(treatment_cost) AS Second_Highest_Cost
FROM Treatments
WHERE treatment_cost < (
    SELECT MAX(treatment_cost)
    FROM Treatments
);

SELECT d.doctor_name,
COUNT(a.patient_id) AS Patient_Count
FROM Doctors d
JOIN Admissions a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_name
HAVING COUNT(a.patient_id) > 1;

SELECT 
admission_id,
DATEDIFF(discharge_date, admission_date) AS Stay_Days
FROM Admissions;

SELECT 
patient_id,
treatment_cost,
RANK() OVER (ORDER BY treatment_cost DESC) AS Cost_Rank
FROM Treatments;