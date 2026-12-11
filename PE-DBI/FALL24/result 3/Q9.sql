CREATE or ALTER TRIGGER insertDoctor 
on Doctors 
instead of INSERT
AS
BEGIN
    insert into Doctors (DoctorID, FirstName, LastName, PhoneNumber, Email, DepartmentID)
    SELECT 
    i.DoctorID,
    i.FirstName,
    i.LastName,
    i.PhoneNumber,
    i.Email,
    ISNULL(i.DepartmentID,
    (select d.DepartmentID
    from Departments d
    WHERE d.Name = 'Cardiology'))
    from inserted i
END



insert into Doctors (DoctorID, FirstName, LastName, PhoneNumber, Email, DepartmentID)
values (70,'Van Chien','Nguyen', '0928367812', 'chiennv@gmail.com', null),
(71,'Thi Binh','Nguyen', '0989278127', 'binhnt@yahoo.com',5)

SELECT * from Doctors
SELECT * from Departments

