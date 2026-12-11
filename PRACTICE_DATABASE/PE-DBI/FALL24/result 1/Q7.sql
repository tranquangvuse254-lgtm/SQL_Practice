with years as (
    SELECT distinct
     YEAR(a.AppointmentDate) year
    from Appointments a
),
Dipartment as (
    SELECT d.DepartmentID,
    d.Name
     FROM Departments d 
     WHERE d.name in ('Cardiology',
        'Neurology',
        'Pediatrics',
        'Dermatology',
        'Oncology')
),
totalCost as (
    SELECT d.DepartmentID,
    d.Name,
    YEAR(a.AppointmentDate) yy,
    SUM(t.Cost) sum
    from Doctors dt 
    join Departments d on dt.DepartmentID = d.DepartmentID
    join Appointments a on a.DoctorID = dt.DoctorID
    join AppointmentTests at on at.AppointmentID = a.AppointmentID
    join Tests t on t.TestID = at.TestID
    WHERE d.Name in (
        'Cardiology',
        'Neurology',
        'Pediatrics',
        'Dermatology',
        'Oncology')
        group by 
        d.DepartmentID,
        d.Name,
        YEAR(a.AppointmentDate)
)
SELECT d.DepartmentID,
d.Name,
y.[year],
tc.[sum]
from years y
cross join Dipartment d
left join totalCost tc on tc.DepartmentID = d.DepartmentID 
and y.[year] = tc.yy
ORDER BY
    y.[Year],
    d.DepartmentID







