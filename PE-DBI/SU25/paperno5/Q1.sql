
CREATE TABLE Employee (
    empCode VARCHAR(20) PRIMARY KEY,
    jobTitle TEXT,
    FName NVARCHAR(30),
    LName NVARCHAR(30)
);


CREATE TABLE Project (
    projectCode VARCHAR(30) PRIMARY KEY,
    title TEXT,
    type NVARCHAR(50)
);


CREATE TABLE Tasks (
    taskNumber INT PRIMARY KEY,
    description NVARCHAR(100),
    empCode VARCHAR(20),
    projectCode VARCHAR(30),
    FOREIGN KEY (empCode) REFERENCES Employee(empCode),
    FOREIGN KEY (projectCode) REFERENCES Project(projectCode)
);