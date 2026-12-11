DELETE from Prescriptions 
WHERE RecordID IN
(
    select RecordID from MedicalRecords m
    WHERE AppointmentID in ('159', '160')
)
DELETE from Billing
WHERE AppointmentID in ('159', '160')

DELETE from MedicalRecords
WHERE AppointmentID in ('159', '160')

DELETE from Appointments 
WHERE AppointmentID in ('159', '160')


SELECT * from Prescriptions
SELECT * from MedicalRecords
SELECT * from Billing
SELECT * from Appointments