CREATE table Department (
    departmentID VARCHAR(20) primary key,
    name NVARCHAR(50)
)
CREATE TABLE Student (
    Major NVARCHAR(50),
)
CREATE TABLE Employee (
    salary money,
    startDate date,
    departmentID VARCHAR(20),
    foreign key (departmentID) references Department(departmentID)
)
CREATE table Person (
    personID int,
    FirstName VARCHAR(30),
    LastName varchar(30),
    
)