SELECT d.DoctorID,
d.FullName,
p.PrescriptionID,
p.Medicine,
p.Dosage,
p.PrescriptionDate,
pa.PatientID,
CONCAT(pa.FirstName, ' ', pa.LastName)
from Doctors d 
left join Prescriptions p on p.DoctorID =d.DoctorID
and p.PrescriptionDate >= '2020-05-15' 
and  p.PrescriptionDate  <= '2020-09-15'
left join Patients pa on pa.PatientID = p.PatientID


