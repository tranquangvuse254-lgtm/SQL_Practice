create or ALTER FUNCTION F1 (
@Diagnosis NVARCHAR(255),
@year int
)
returns INT
AS BEGIN 
DECLARE @result INT
    SELECT @result = count( distinct PatientID) 
        FROM  MedicalRecords mr 
        WHERE mr.Diagnosis = @Diagnosis
        and YEAR(mr.RecordDate) = @year
    
return @result
end

go

select distinct Diagnosis, YEAR(RecordDate) as Year, dbo.F1(Diagnosis, YEAR(RecordDate)) as NumberOfPatients
from MedicalRecords
where RecordDate < '2022-01-01'



