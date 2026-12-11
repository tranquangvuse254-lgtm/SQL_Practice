with doctorTop as (
    select 
    d.DoctorID,
    d.DepartmentID,
    dp.Name,
    CONCAT(d.FirstName, ' ', d.LastName) DoctorFullName,
    COUNT(mr.RecordID) NumberOfRecords
    from Doctors D
    JOIN Departments dp on dp.DepartmentID = d.DepartmentID
    join Appointments a on a.DoctorID = d.DoctorID
    join MedicalRecords mr on mr.AppointmentID = a.AppointmentID
    GROUP BY 
    d.DoctorID,
    d.DepartmentID,
    dp.Name,
    d.FirstName, 
    d.LastName
),
maxRecord as (
    SELECT dt.DepartmentID,
    MAX(dt.NumberOfRecords) max
     from doctorTop dt
     GROUP BY dt.DepartmentID
)
SELECT
ROW_NUMBER() OVER (ORDER BY dtt.DepartmentID) AS STT, -- cot danh so windowFunction
 dtt.DepartmentID,
dtt.Name,
dtt.DoctorID,
dtt.DoctorFullName,
dtt.NumberOfRecords
from doctorTop dtt
join maxRecord mrd on dtt.DepartmentID = mrd.DepartmentID
WHERE dtt.NumberOfRecords = mrd.[max]