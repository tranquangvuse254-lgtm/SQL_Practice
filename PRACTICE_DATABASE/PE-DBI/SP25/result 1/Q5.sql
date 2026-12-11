with bloodtype as (
    SELECT p.PatientID,
    p.FirstName,
    p.LastName,
    p.BloodType
    from Patients p 
    where p.BloodType in ('A+', 'A-')
),
Calculation as (
    
    SELECT 
    b.PatientID , 
    COUNT(mr.AppointmentID ) as NumberOfAppointments,
    sum(b.TotalAmount) as [SumOfBilling TotalAmount]
    from MedicalRecords mr 
    join Billing b on b.AppointmentID = mr.AppointmentID
    join Appointments pr on pr.AppointmentID = b.AppointmentID
    where YEAR(pr.AppointmentDate)  BETWEEN 2020 and 2021
    group by b.PatientID
)
SELECT bt.PatientID,
bt.FirstName,
bt.LastName,
bt.BloodType,
ISNULL(c.NumberOfAppointments, 0),
ISNULL(c.[SumOfBilling TotalAmount], 0)  
from bloodtype bt
LEFT JOIN Calculation c on c.PatientID = bt.PatientID