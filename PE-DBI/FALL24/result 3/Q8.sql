CREATE or ALTER FUNCTION F2(
    @testID INT
)
returns INT
AS
BEGIN
DECLARE @NumberOfPatients int
SET @NumberOfPatients = (
    select COUNT( distinct p.PatientID) cnt
    from Patients p 
    JOIN Appointments a 
        on p.PatientID = a.PatientID
    JOIN AppointmentTests ap
        on ap.AppointmentID = a.AppointmentID
    WHERE ap.TestID =@testID
)
return @NumberOfPatients

END

go

SELECT TestID, Name, dbo.F2(TestID) as NumberOfPatients
 from Tests 
 WHERE TestID in (9,10,11,12)


 select *
    from Patients p 
    JOIN Appointments a 
        on p.PatientID = a.PatientID
    JOIN AppointmentTests ap
        on ap.AppointmentID = a.AppointmentID
        WHERE ap.TestID = 9
