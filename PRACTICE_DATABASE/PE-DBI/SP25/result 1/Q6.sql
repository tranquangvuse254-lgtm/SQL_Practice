

    SELECT
    d.Specialty,
    d.DoctorID,
    d.FullName,
    x.SumOfTotalAmount
FROM Doctors d
JOIN (
    SELECT
        a.DoctorID,
        SUM(b.TotalAmount) AS SumOfTotalAmount
    FROM Billing b
    JOIN Appointments a
        ON a.AppointmentID = b.AppointmentID
    GROUP BY a.DoctorID
) x
    ON x.DoctorID = d.DoctorID
WHERE x.SumOfTotalAmount = (
    SELECT MAX(x2.SumOfTotalAmount)
    FROM Doctors d2
    JOIN (
        SELECT
            a2.DoctorID,
            SUM(b2.TotalAmount) AS SumOfTotalAmount
        FROM Billing b2
        JOIN Appointments a2
            ON a2.AppointmentID = b2.AppointmentID
        GROUP BY a2.DoctorID
    ) x2
        ON x2.DoctorID = d2.DoctorID
    WHERE d2.Specialty = d.Specialty
)
ORDER BY
    d.Specialty ASC,
    d.DoctorID ASC;
    


with doctorTotal as (
    select 
    d.Specialty,
    d.DoctorID,
    d.FullName,
    SUM(b.TotalAmount) AS SumOfTotalAmount
    from Doctors D
    join Appointments a on a.DoctorID = d.DoctorID 
    join Billing b on a.AppointmentID =b.AppointmentID
    GROUP BY 
    d.Specialty,
    d.DoctorID,
    d.FullName
),
MaxTotal as (
    SELECT 
    dt.Specialty,
    Max(dt.SumOfTotalAmount) max
    from doctorTotal dt
    GROUP BY dt.Specialty
)

SELECT doc.Specialty,
doc.DoctorID,
doc.FullName,
doc.SumOfTotalAmount
from MaxTotal Mt
join doctorTotal doc on mt.Specialty = doc.Specialty
 AND mt.[max] = doc.SumOfTotalAmount
 order by doc.Specialty, doc.DoctorID






