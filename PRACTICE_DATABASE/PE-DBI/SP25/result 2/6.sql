SELECT 
dt.Specialty,
dt.DoctorID,
dt.FullName,
sum(b.TotalAmount) SumOfTotalAmount
from Doctors dt
JOIN Appointments Ap on dt.DoctorID = ap.DoctorID
join Billing b on b.AppointmentID = ap.AppointmentID
GROUP BY 
dt.Specialty,
dt.DoctorID,
dt.FullName
having sum(b.TotalAmount) = (
SELECT MAX(x.[SUM]) from (
SELECT SUM(b.TotalAmount) SUM
 from Billing b
 JOIN Appointments a on a.AppointmentID = b.AppointmentID
 JOIN Doctors d on a.DoctorID = d.DoctorID
) x
)

WITH x as (
    SELECT 
    dt.Specialty,
    dt.DoctorID,
    dt.FullName,
    sum(b.TotalAmount) SumOfTotalAmount
    from Doctors dt
    JOIN Appointments Ap on dt.DoctorID = ap.DoctorID
    join Billing b on b.AppointmentID = ap.AppointmentID
    GROUP BY
    dt.Specialty,
    dt.DoctorID,
    dt.FullName
),
y as (
    SELECT a.Specialty,
    MAX(a.SumOfTotalAmount) max
     from x as a
     GROUP by a.Specialty
)
SELECT x.Specialty,
x.DoctorID,
x.FullName,
y.[max]
from x 
join y on x.Specialty = y.Specialty
WHERE x.SumOfTotalAmount = y.[max]
ORDER by  x.Specialty,
x.DoctorID

