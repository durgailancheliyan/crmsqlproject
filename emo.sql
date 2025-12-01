create database emp
CREATE TABLE T_Employee (
    EmpCode INT PRIMARY KEY, 
    EmployeeName VARCHAR(100) NOT NULL,
    Emailld VARCHAR(100) UNIQUE NOT NULL,
    JoiningDate DATE NOT NULL,
    Departmentld INT,
    Status VARCHAR(50),
    FOREIGN KEY (Departmentld) REFERENCES T_Department(Departmentld)
);
insert into T_Employee (EmpCode,EmployeeName ,Emailld,JoiningDate ,Departmentld ,
    Status ) values (101,'ram','ram@gmail.com','2024-07-10',1,'t'),
	(102,'maha','maha@gmail.com','2024-08-10',1,'t'),
	(103,'kaviya','kaviya@gmail.com','2024-09-10',1,'t')
	update T_Employee set Departmentld = 3 where EmpCode=103
CREATE TABLE T_Department (
    Departmentld INT PRIMARY KEY, 
    DepartmentName VARCHAR(100) NOT NULL
);
insert into T_Department (Departmentld ,  DepartmentName ) 
values (1,'CS'),(2,'IT'),(3,'ECE'),(4,'EEE')

CREATE TABLE T_Salary (
    Salaryld INT PRIMARY KEY,
    Empid INT,
    Salary DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (Empid) REFERENCES T_Employee(EmpCode)
);
insert into T_Salary values(1,101,40000),(2,102,50000),(3,103,60000)
select * from T_Salary
select * from T_Department
select * from T_Employee
select a.EmpCode ,a.EmployeeName,a.JoiningDate,b.DepartmentName,Salary
from T_Employee as a
inner join T_Department as b on a.Departmentld =b.Departmentld 
inner join T_Salary as c on a.EmpCode= c.Empid

CREATE TRIGGER after_insertoffi
AFTER INSERT ON office
FOR EACH ROW
BEGIN
    INSERT INTO empdetails (rollno, empname, age, phoneno, address, place)
    VALUES (NEW.rollno, NEW.empname, NULL, NULL, NULL, NULL);
END;













alter PROCEDURE spRegisterNewEmployee
    @EmpCode NVARCHAR(50),
    @EmployeeName NVARCHAR(100),
    @EmailId NVARCHAR(100),
    @JoiningDate DATE,
    @Departmentld INT
AS
BEGIN
    INSERT INTO T_Employee (EmpCode, EmployeeName, Emailld, JoiningDate, Departmentld, Status)
    VALUES (@EmpCode, @EmployeeName, @EmailId, @JoiningDate, @Departmentld, 1)
ENd
select * from T_Employee

create  PROCEDURE spGetEmployees
AS
BEGIN
    SELECT e.EmpCode, e.EmployeeName, e.Emailld, d.DepartmentName, s.Salary, e.Status
    FROM T_Employee e
   inner JOIN T_Department d ON e.Departmentld = d.Departmentld
    left JOIN T_Salary s ON e.EmpCode = s.Empid
    WHERE e.Status = 't'
END
EXEC spGetEmployees


use dotnet
SELECT e.EmpCode, e.EmployeeName, e.Emailld, d.DepartmentName, s.Salary, e.Status
    FROM T_Employee e
   inner JOIN T_Department d ON e.Departmentld = d.Departmentld
    left JOIN T_Salary s ON e.EmpCode = s.Empid
    WHERE e.Status = 't'

create  PROCEDURE spUpdateEmployeeDetails
    @EmpCode NVARCHAR(50),
    @Departmentld INT,
    @Salary DECIMAL(18,2)
AS
BEGIN
    UPDATE T_Employee
    SET Departmentld = @Departmentld
    WHERE EmpCode = @EmpCode;

    UPDATE T_Salary
    SET Salary = @Salary
    WHERE EmpCode = @EmpCode;
END

CREATE PROCEDURE spRemoveEmployee
    @EmpCode NVARCHAR(50)
AS
BEGIN
    UPDATE T_Employee
    SET Status = 0
    WHERE EmpCode = @EmpCode;
END

EXEC spGetActiveEmployees ;


