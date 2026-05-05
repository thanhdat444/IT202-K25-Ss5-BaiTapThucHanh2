CREATE DATABASE Company_db2;

USE Company_db2;

CREATE TABLE Employees (
    EmpId INT PRIMARY KEY,
    EmpName VARCHAR(100),
    Salary INT,
    DeptId INT,
    Phone VARCHAR(15)
);

INSERT INTO Employees (EmpId, EmpName, Salary, DeptId, Phone) 
VALUES
(101, 'Nguyễn Thị Mai', 800, 1, '0901112233'),
(102, 'Trần Văn Hùng', 400, 2, '0912223344'),
(103, 'Lê Hoàng Phúc', 1500, 1, '0923334455'),
(104, 'Nguyễn Tuấn Anh', 2500, 3, '0934445566'),
(105, 'Phạm Trà My', 600, 2, '0945556677');

SELECT * FROM Employees
WHERE Salary > 800;

SELECT * FROM Employees
WHERE Salary BETWEEN 500 AND 1500;

SELECT * FROM Employees
WHERE DeptId IN (1,3);

SELECT * FROM Employees
WHERE EmpName LIKE 'Nguyễn%';

SELECT EmpId,EmpName,Salary,
	CASE
		WHEN Salary < 500 THEN 'Thực tập'
        WHEN Salary < 1000 THEN 'Nhân viên'
        WHEN Salary < 2000 THEN 'Trưởng nhóm'
        ELSE 'Quản lý'
	END AS SalaryLevel
FROM Employees;