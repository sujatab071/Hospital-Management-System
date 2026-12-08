CREATE database DA_hospiltaL_db;
use DA_hospiltaL_db;
CREATE table Patients(Patient_ID INT primary key, Patient_Name varchar(100) not null,
 Gender varchar(20) not null, Age int not null, City varchar(100) not null,
 Blood_Group varchar (20) not null);

create table Doctors(Doctor_ID int primary key, Doctor_Name varchar(100) not null, 
Specilization varchar(50) not null, Experience_Years int not null, 
Consultation_Fees int not null);
 
 create table Departments(Department_ID INT primary key, 
 Department_Name varchar(100) not null, Department_Location varchar(50) not null);
 
 CREATE TABLE Admissions (
    Admission_ID INT PRIMARY KEY,Patient_ID INT,Doctor_ID INT,Department_ID INT,
    Admission_Date DATE,Discharge_Date DATE,Admission_Type VARCHAR(30),
	Diagnosis VARCHAR(100),Treatment_Cost DECIMAL(10,2),Payment_Status VARCHAR(30),

    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID),
	FOREIGN KEY (Doctor_ID) REFERENCES Doctors(Doctor_ID),
	FOREIGN KEY (Department_ID) REFERENCES Departments(Department_ID)
);
 
INSERT INTO Patients VALUES
(1, 'Rahul Sharma', 'Male', 25, 'Nagpur', 'O+'),
(2, 'Priya Patil', 'Female', 32, 'Pune', 'A+'),
(3, 'Amit Verma', 'Male', 45, 'Mumbai', 'B+'),
(4, 'Sneha Joshi', 'Female', 28, 'Nagpur', 'AB+'),
(5, 'Rohan Gupta', 'Male', 67, 'Delhi', 'O-'),
(6, 'Neha Singh', 'Female', 52, 'Pune', 'B-'),
(7, 'Karan Shah', 'Male', 38, 'Mumbai', 'A+'),
(8, 'Pooja Deshmukh', 'Female', 19, 'Nagpur', 'O+'),
(9, 'Vikas More', 'Male', 72, 'Delhi', 'AB+'),
(10, 'Anjali Rao', 'Female', 41, 'Pune', 'A-');

SELECT * FROM Patients;

INSERT INTO Doctors VALUES
(101, 'Dr. Amit Kumar', 'Cardiology', 12, 1000),
(102, 'Dr. Priya Sharma', 'Neurology', 8, 800),
(103, 'Dr. Rahul Verma', 'Orthopedics', 15, 1200),
(104, 'Dr. Sneha Patil', 'Dermatology', 5, 600),
(105, 'Dr. Neha Gupta', 'Cardiology', 10, 900),
(106, 'Dr. Raj Mehta', 'General Medicine', 3, 500);

select * FROM doctors;

INSERT INTO Departments VALUES
(201, 'Cardiology', 'First Floor'),
(202, 'Neurology', 'Second Floor'),
(203, 'Orthopedics', 'Third Floor'),
(204, 'Dermatology', 'First Floor'),
(205, 'General Medicine', 'Ground Floor');

select * from departments;

INSERT INTO Admissions VALUES
(1001, 1, 101, 201, '2026-01-05', '2026-01-10',
 'Emergency', 'Heart Disease', 45000, 'Paid'),

(1002, 2, 102, 202, '2026-01-08', '2026-01-12',
 'Regular', 'Migraine', 18000, 'Pending'),

(1003, 3, 103, 203, '2026-02-10', '2026-02-18',
 'Emergency', 'Fracture', 55000, 'Paid'),

(1004, 4, 104, 204, '2026-02-15', '2026-02-17',
 'Regular', 'Skin Allergy', 8000, 'Paid'),

(1005, 5, 101, 201, '2026-03-01', '2026-03-08',
 'Emergency', 'Heart Disease', 65000, 'Pending'),

(1006, 6, 105, 201, '2026-03-10', '2026-03-14',
 'Regular', 'Blood Pressure', 25000, 'Paid'),

(1007, 7, 103, 203, '2026-04-05', '2026-04-12',
 'Regular', 'Joint Pain', 35000, 'Paid'),

(1008, 8, 106, 205, '2026-04-15', '2026-04-17',
 'Emergency', 'Fever', 7000, 'Pending'),

(1009, 9, 102, 202, '2026-05-01', '2026-05-09',
 'Emergency', 'Neurological Disorder', 60000, 'Paid'),

(1010, 10, 105, 201, '2026-05-12', '2026-05-16',
 'Regular', 'Heart Disease', 30000, 'Paid');

select * from admissions;
























