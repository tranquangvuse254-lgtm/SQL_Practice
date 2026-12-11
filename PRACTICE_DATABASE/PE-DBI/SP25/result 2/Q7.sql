WITH getDoctor as (
    SELECT 
    dt.DoctorID,
    dt.FullName,
    mr.Diagnosis,
    count(mr.RecordID) cnt
    FROM MedicalRecords mr
    JOIN Doctors dt on dt.DoctorID = mr.DoctorID
    GROUP BY
    dt.DoctorID,
    dt.FullName,
    mr.Diagnosis
),
max as (
    SELECT MAX(gd.cnt) max,
    gd.DoctorID
    from getDoctor gd
    group by gd.DoctorID
)
SELECT DISTINCT
 g.DoctorID,
g.FullName,
g.Diagnosis,
p.PatientID,
CONCAT(p.FirstName, ' ', p.LastName) as PatientFullName
from getDoctor g
JOIN MedicalRecords m on m.DoctorID = g.DoctorID
and m.Diagnosis = g.Diagnosis
JOIN Patients p on p.PatientID = m.PatientID
JOIN max ma on ma.DoctorID = g.DoctorID 
and g.cnt = ma.[max]

ORDER BY 
g.FullName,
g.Diagnosis,
p.PatientID