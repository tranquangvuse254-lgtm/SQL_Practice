WITH getdepart as (
    SELECT 
    dp.DepartmentID,
dp.Name,
YEAR(a.AppointmentDate) [Year],
SUM(t.Cost) sum
FROM Departments dp 
JOIN Doctors d on d.DepartmentID = dp.DepartmentID
JOIN Appointments a on a.DoctorID = d.DoctorID
JOIN AppointmentTests at on at.AppointmentID = a.AppointmentID
join Tests t on t.TestID = at.TestID
WHERE dp.Name in (
        'Cardiology',
        'Dermatology',
        'Neurology',
        'Oncology',
        'Pediatrics'
)
GROUP BY 
dp.DepartmentID,
dp.Name,
YEAR(a.AppointmentDate)

),
getde as (
    SELECT d.Name,
    d.DepartmentID
    FROM Departments d
    WHERE d.Name IN(
        'Cardiology',
        'Dermatology',
        'Neurology',
        'Oncology',
        'Pediatrics'
)
),
getyear as(
    SELECT distinct YEAR(a.AppointmentDate) [Year]
    from Appointments a
)
SELECT
g.DepartmentID,
g.Name,
gy.[Year],
gp.[sum]
from getyear gy
CROSS JOIN getde g
LEFT JOIN getdepart gp on g.DepartmentID = gp.DepartmentID
and gy.[Year] = gp.[Year]
