with getdepart as (
    SELECT 
    dp.DepartmentID,
    dp.Name,
    d.DoctorID,
    CONCAT(d.FirstName, ' ', d.LastName) fullName,
    COUNT(mr.RecordID) cnt
    FROM Departments dp
    JOIN Doctors d 
        on d.DepartmentID = dp.DepartmentID
    JOIN Appointments a 
        on a.DoctorID = d.DoctorID
    JOIN MedicalRecords mr 
        on mr.AppointmentID = a.AppointmentID
    GROUP BY 
    dp.DepartmentID,
    dp.Name,
    d.DoctorID,
    d.FirstName,
    d.LastName
),
getRank as (
    SELECT *,
    RANK() OVER(
        partition by gd.DepartmentID
        ORDER BY gd.cnt desc
    ) r
    from getdepart gd
)
SELECT g.DepartmentID,
g.Name,
g.DoctorID,
g.fullName,
g.cnt
from getRank g
WHERE g.r =1