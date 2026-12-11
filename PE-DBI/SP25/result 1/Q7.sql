with doctorTop as (
select 
 d.DoctorID,
d.FullName,
mr1.Diagnosis,
COUNT(mr1.RecordID) cnt
from Doctors d
join MedicalRecords mr1 on mr1.DoctorID = d.DoctorID
group by  d.DoctorID,
d.FullName,
mr1.Diagnosis
),
max as (
    select dt.DoctorID,
    MAX(dt.cnt) max
     from doctorTop dt
     group by dt.DoctorID
)
SELECT distinct 
dtt.DoctorID,
dtt.FullName DoctorFullName,
mr.Diagnosis,
p.PatientID,
CONCAT(p.FirstName, ' ', p.LastName) PatientFullName
 from doctorTop dtt 
 join max m on m.DoctorID = dtt.DoctorID and m.[max] = dtt.cnt    
join MedicalRecords mr on mr.DoctorID = m.DoctorID  and mr.Diagnosis = dtt.Diagnosis
join Patients p on p.PatientID = mr.PatientID
ORDER BY FullName,
Diagnosis, 
PatientID


