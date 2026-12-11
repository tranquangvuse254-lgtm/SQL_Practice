create table Patients (
    patientID int PRIMARY KEY,
    firstName NVARCHAR(50),
    surName NVARCHAR(50)
)
create table emailPatients (
    patientID int,
    email NVARCHAR(20),
    PRIMARY KEY ( patientID, email),
    FOREIGN KEY (patientID) REFERENCES Patients(patientID)
)
CREATE TABLE Departments(
    departmentID int PRIMARY KEY,
    name NVARCHAR(100)
)
create table Doctors(
    SSN NVARCHAR(20) PRIMARY KEY,
    Specialty NVARCHAR(60),
    FullName NVARCHAR(100),
    departmentID int,
    FOREIGN KEY (departmentID) REFERENCES Departments(departmentID)
)
CREATE table Appointments (
    patientID int,
    SSN NVARCHAR(20),
    appointmentTime datetime,
    status NVARCHAR(50),
    PRIMARY KEY (patientID, SSN, appointmentTime),
    FOREIGN KEY (patientID) REFERENCES Patients(patientID),
    FOREIGN KEY (SSN) REFERENCES Doctors(SSN)
)

