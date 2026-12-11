SELECT p.PatientID,
p.FirstName,
 p.LastName,
 p.BloodType,
 isnull(x.cnt,0) as NumberOfAppontments,
 isnull(x.[sum],0) as SumOfBillingTotalAmount
from Patients p 
left JOIN (
SELECT a.PatientID,
 isnull(COUNT(distinct a.AppointmentID),0) cnt,
isnull(SUM(distinct b.TotalAmount),0) sum
 from Appointments A
 join Billing b 
    on a.PatientID = b.PatientID
    WHERE year(a.AppointmentDate) BETWEEN '2020' and '2021'
group by a.PatientID
) x on x.PatientID = p.PatientID
WHERE p.BloodType IN ('A+', 'A-')