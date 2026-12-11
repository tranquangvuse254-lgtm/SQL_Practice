select ap.id, ap.code, ap.name, al.country, ap.[state], ap.city
from airline al
join airport ap on al.id = ap.id
WHERE al.country in ( 'United States' , 'United Kingdom')




CREATE TABLE Employees (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary MONEY,
    Gender BIT,
    Address NVARCHAR(255),

    ManageDepartmentID INT,
    HasDepartmentID INT,
    ControlDepartmentID INT UNIQUE,

    FOREIGN KEY (ManageDepartmentID)
        REFERENCES Departments(DepartmentID),

    FOREIGN KEY (HasDepartmentID)
        REFERENCES Departments(DepartmentID),

    FOREIGN KEY (ControlDepartmentID)
        REFERENCES Departments(DepartmentID)
);