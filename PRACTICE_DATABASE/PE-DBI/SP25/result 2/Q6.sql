with doctorTop as (
SELECT 
ds.Specialty,
ds.DoctorID,
ds.FullName,
sum(bl.TotalAmount) SumOfTotalAmount
from Doctors ds 
join Appointments aa on aa.DoctorID = ds.DoctorID
join Billing bl on bl.AppointmentID = aa.AppointmentID
GROUP BY 
ds.Specialty,
ds.DoctorID,
ds.FullName
),
maxTotal as (
select 
x.Specialty,
MAX(x.[sum]) max
 FROM
(select 
d.Specialty,
d.DoctorID,
d.FullName,
SUM(b.TotalAmount) sum
from Doctors D
join Appointments a on a.DoctorID = d.DoctorID
join Billing b on b.AppointmentID = a.AppointmentID
GROUP BY
d.Specialty,
d.DoctorID,
d.FullName
) x
group by x.Specialty
) 
SELECT dt.Specialty,
dt.DoctorID,
dt.FullName,
mt.[max]
from doctorTop dt
JOIN maxTotal mt on dt.Specialty = mt.Specialty
and dt.SumOfTotalAmount = mt.[max]
ORDER BY dt.Specialty, dt.DoctorID