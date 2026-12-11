create table Universities (
    universityID int PRIMARY KEY,
    name NVARCHAR(200),
    street NVARCHAR(50),
    city NVARCHAR(50)
)

CREATE table Employees(
    empID int PRIMARY KEY,
    universityID int,
    FullName NVARCHAR(60),
    gender NVARCHAR(10),
    FOREIGN KEY (universityID) REFERENCES Universities(universityID)
)
CREATE table EmployeesPhone(
    phone NVARCHAR(20),
    empID int,
    PRIMARY KEY(phone, empID),
    FOREIGN KEY (empID) REFERENCES Employees(empID)
)

create TABLE Departments (
    depID int PRIMARY KEY,
    name NVARCHAR(100)
)
CREATE TABLE Professors(
     empID int PRIMARY KEY,
    field NVARCHAR(100) ,
    depID int,
    FOREIGN KEY (depID) REFERENCES Departments(depID),
    FOREIGN KEY (empID) REFERENCES Employees(empID)
)
