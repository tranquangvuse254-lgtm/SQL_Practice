-- Select * 
-- from 


SELECT dt.DoctorID, dt.FirstName, 
dt.LastName,
dpm.Name,
x.cnt NumberOfAppointments
 from Doctors dt 
 left join Departments dpm on dpm.DepartmentID = dt.DepartmentID
 left JOIN
(SELECT d.DoctorID,
COUNT(a.AppointmentID) cnt
from Doctors d 
join Departments dp on d.DepartmentID = dp.DepartmentID 
left JOIN Appointments a on a.DoctorID = d.DoctorID and YEAR(a.AppointmentDate) = '2023'
and a.[Status] = 'Completed'
GROUP BY
 d.DoctorID) x on x.DoctorID = dt.DoctorID
where dpm.Name in ('Pediatrics' , 'General Surgery') 
ORDER BY x.cnt desc, dt.DoctorID
