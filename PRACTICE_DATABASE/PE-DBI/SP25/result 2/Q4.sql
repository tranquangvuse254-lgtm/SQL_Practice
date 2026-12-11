select d.DoctorID,
d.FullName as DoctorFullName,
p.PrescriptionID,
p.Medicine,
p.Dosage,
p.PrescriptionDate,
pt.PatientID,
concat(pt.FirstName , ' ', pt.LastName) PatientFullName
FROM Doctors D
LEFT join Prescriptions P
    on p.DoctorID = d.DoctorID
and p.PrescriptionDate >= '20200515'
  AND p.PrescriptionDate < '20200915'
LEFT JOIN Patients pt
    on pt.PatientID = p.PatientID

ORDER BY DoctorFullName,
p.PrescriptionDate

SELECT * from Prescriptions
