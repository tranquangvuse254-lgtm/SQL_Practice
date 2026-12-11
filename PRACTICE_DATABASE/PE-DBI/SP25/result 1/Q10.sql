CREATE or ALTER PROCEDURE Sp1
@PatientID int, 
@DoctorlD int, 
@RecordID int, 
@Medicine nvarchar(100), 
@Dosage nvarchar(100), 
@Instructions nvarchar(255), 
@PrescriptionDate datetime
as BEGIN 
 begin TRY
    begin TRANSACTION
if not exists (
    SELECT 1
    FROM MedicalRecords mr
    WHERE mr.RecordID = @RecordID
    and mr.DoctorID = @DoctorlD
    and mr.PatientID = @PatientID
    and @PrescriptionDate >= mr.RecordDate
)
    BEGIN
        rollback TRANSACTION 
        RETURN 0
    end

INSERT into Prescriptions(PatientID, DoctorID, RecordID, Medicine, Dosage, Instructions, PrescriptionDate)
VALUES (@PatientID, @DoctorlD, @RecordID, @Medicine, @Dosage, @Instructions, @PrescriptionDate)

    COMMIT TRANSACTION
    return 1
end TRY
    BEGIN CATCH 
        if XACT_STATE() <> 0
        ROLLBACK TRANSACTION

        return 0
    end CATCH
END

declare @r int
exec @r = Sp1 16, 9, 200, 'Ibuprofen', '2 pills daily', 'Take with water', '2021-08-15 09:00:00.000'
select @r as Result
exec @r = Sp1 16, 9, 200, 'Aspirin', '1 pill daily', 'After meal', '2021-08-13 09:00:00.000'
select @r as Result
exec @r = Sp1 16, 9, 99999, 'Aspirin', '1 pill daily', 'After meal', '2021-08-15 09:00:00.000'
select @r as Result

    SELECT * from Prescriptions
