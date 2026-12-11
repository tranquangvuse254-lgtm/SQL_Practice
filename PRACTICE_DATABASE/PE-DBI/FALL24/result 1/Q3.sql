SELECT  a.AppointmentID,
a.AppointmentDate,
p.PatientID,
p.FirstName,
p.LastName,
a.Reason,
a.[Status]
FROM Appointments a 
join Patients p on p.PatientID = a.PatientID
WHERE p.FirstName = 'Hannah' and p.LastName = 'Garcia'