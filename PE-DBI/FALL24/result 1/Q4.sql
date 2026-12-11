SELECT distinct
 p.PatientID,
p.FirstName,
p.LastName,
FORMAT(p.DateOfBirth, 'yyyy-MM-dd') DateOfBirth,
p.Email
FROM Patients p 
JOIN Appointments a on a.PatientID = p.PatientID
join Doctors d on d.DoctorID = a.DoctorID
join Departments dp on dp.DepartmentID = d.DepartmentID
WHERE dp.Name = 'Cardiology' and YEAR(a.AppointmentDate) BETWEEN 2021 and 2024