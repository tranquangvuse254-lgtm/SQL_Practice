SELECT a.AppointmentID, a.AppointmentDate,
a.DoctorID, 
d.FullName,
d.Specialty,
p.PatientID,
CONCAT(p.FirstName, ' ', p.LastName)
from Doctors D
join Appointments a on a.DoctorID = d.DoctorID
join Patients p on p.PatientID = a.PatientID
WHERE d.Specialty = 'Orthopedics'