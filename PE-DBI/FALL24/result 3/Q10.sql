DELETE from AppointmentTests
WHERE TestID in('2', '3')
DELETE from Tests 
WHERE Name = 'MRI Scan' or Name =  'X-Ray'

SELECT * from Appointments
SELECT * from AppointmentTests -- 15 290
WHERE TestID in ('2', '3')
SELECT * from Tests --2  50

CREATE TABLE Staff (
    StaffID NCHAR(7) PRIMARY KEY,
    Phone NCHAR(10),
    Name NVARCHAR(30)
)
CREATE TABLE Event (
    EventID NCHAR(20) PRIMARY KEY,
    EventName NVARCHAR(30)
)
CREATE TABLE Work(
    Hours float,
    StaffID NCHAR(7),
    EventID NCHAR(20),
    foreign key (StaffID) references Staff(StaffID),
    foreign key (EventID) references Event(EventID)
)