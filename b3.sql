create database b3ss10;
use b3ss10;


-- Bang Khoa
CREATE TABLE Departments (
Dept_ID INT PRIMARY KEY,
Dept_Name VARCHAR( 100)
);

CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);

CREATE TABLE Invoices (
Invoice_ID INT PRIMARY KEY,
Patient_ID INT,
Dept_ID INT,
Amount DECIMAL(10, 2)
);

INSERT INTO Departments VALUES (1, 'Nội' ), (2, 'Ngoại' );

INSERT INTO Invoices VALUES (101, 1, 1, 500.00), (102, 2, 1, 300.00), (103, 3, 2,
1000.00);
INSERT INTO Patients (Full_Name, Phone, Age, Address)
VALUES 
('Nguyen Van A', '0901234567', 25, 'Ho Chi Minh City'),
('Tran Thi B', '0912345678', 30, 'Ha Noi'),
('Le Van C', '0987654321', 40, 'Da Nang'),
('Pham Thi D', '0978123456', 22, 'Can Tho');

create view Department_Revenue_View 
as 
select 
d.Dept_Name,
count(i.Patient_ID) as total_Patients,
sum(Amount) as total_money 
from Invoices i
join Departments d
on i.Dept_ID = d.Dept_ID
group by i.Dept_ID , d.Dept_Name ;

select * from Department_Revenue_View;
UPDATE Department_Revenue_View
SET total_money = 999999
WHERE Dept_Name = 'Nội';
