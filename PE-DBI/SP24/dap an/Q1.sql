CREATE TABLE Course (
  CourseNo INT PRIMARY KEY,
  title NVARCHAR(255)
);

CREATE TABLE Student (
  studentid INT PRIMARY KEY	,
  name NVARCHAR(50),
  department Nvarchar(200)
);

CREATE TABLE Registration (
  CourseID INT FOREIGN KEY REFERENCES Course(CourseNo),
  studentid INT FOREIGN KEY REFERENCES Student(studentid),
  registrationNo int, Time datetime,
  PRIMARY KEY (CourseID, StudentID,registrationNo)
);