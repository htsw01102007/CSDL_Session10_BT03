CREATE TABLE Departments (
Dept_ID INT PRIMARY KEY,
Dept_Name VARCHAR(100)
);

CREATE TABLE Invoices (
Invoice_ID INT PRIMARY KEY,
Patient_ID INT,
Dept_ID INT,
Amount DECIMAL(10, 2)
);

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100)
);

INSERT INTO Departments VALUES 
(1,'Nội'), 
(2, 'Ngoại');

INSERT INTO Invoices VALUES 
(101, 1, 1, 500.00), 
(102, 2, 1, 300.00), 
(103, 3, 2, 1000.00);

INSERT INTO Patients VALUES 
(1, 'Nguyen Van A'), 
(2, 'Tran Thi B'), 
(3, 'Le Van C');

CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name AS 'Ten_Khoa',
    COUNT(DISTINCT p.Patient_ID) AS 'Tong_Benh_Nhan',
    SUM(i.Amount) AS 'Tong_Doanh_Thu'
FROM Departments d
JOIN Invoices i ON d.Dept_ID = i.Dept_ID
JOIN Patients p ON i.Patient_ID = p.Patient_ID
GROUP BY d.Dept_ID, d.Dept_Name;

SELECT * FROM Department_Revenue_View;

UPDATE Department_Revenue_View
SET Tong_Doanh_Thu = 9000.00
WHERE Ten_Khoa = 'Nội';