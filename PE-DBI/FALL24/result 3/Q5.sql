SELECT d.DoctorID,
d.FirstName,
d.LastName,
dp.Name,
isnull(x.Cnt, 0)
FROM Doctors d
JOIN Departments dp on dp.DepartmentID = d.DepartmentID
and dp.Name IN ('Pediatrics' ,'General Surgery')
LEFT JOIN (
SELECT a.DoctorID,
count(a.AppointmentID) Cnt
from Appointments a
WHERE a.[Status] = 'Completed'
and YEAR(a.AppointmentDate) = 2023
group by a.DoctorID
) x on d.DoctorID = x.DoctorID
ORDER BY x.Cnt desc,
d.DoctorID
