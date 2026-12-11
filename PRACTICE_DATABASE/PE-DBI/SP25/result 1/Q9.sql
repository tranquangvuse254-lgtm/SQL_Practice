CREATE or ALTER TRIGGER Tr1 
on MedicalRecords
INSTEAD of INSERT 
as BEGIN
insert into MedicalRecords (RecordID, PatientID, DoctorID, AppointmentID, Diagnosis, Treatment, Notes, RecordDate)
    SELECT i.RecordID,
    i.PatientID,
    i.DoctorID,
    i.AppointmentID,
    i.Diagnosis,
    i.Treatment,
    i.Notes,
    i.RecordDate
    from inserted i
    join Appointments a on a.AppointmentID = i.AppointmentID
    WHERE 
     exists (
        select 1 
        FROM Appointments a 
        WHERE i.RecordDate >= a.AppointmentDate
        and i.AppointmentID = a.AppointmentID
    )
    OR  exists (
        select 1 
        FROM Patients p
        WHERE i.PatientID = p.PatientID
    )
    OR  exists (
        select 1
        from Doctors d
        WHERE i.DoctorID = d.DoctorID
    )
END

insert into MedicalRecords (RecordID, PatientID, DoctorID, AppointmentID, Diagnosis, Treatment, Notes, RecordDate)
values
(200, 16, 9, 28, 'Migraine', 'Dietary changes', 'Diagnosed with Migraine', '2021-08-14 10:30:00.000'),
(201, 7, 19, 45, 'Arthritis', 'Regular monitoring', 'Monitoring', '2019-03-07 00:00:00.000'),
(202, 40, 21, 60, 'Flu', 'Medication', 'Medication', '2022-01-20 10:00:00.000'),
(203, 58, 1, 70, 'Flu', 'Medication', 'Medication', '2021-01-12 10:00:00.000')

SELECT * from MedicalRecords

DELETE from MedicalRecords 
WHERE RecordID in ('200', '201', '202', '203')