CREATE PROCEDURE InsertProgram
@FaculttyID int,
@ProgramName NVARCHAR(150),
@DegreeType NVARCHAR(50),
@DurationYear int
AS
BEGIN
if EXISTS (
    SELECT * 
    from Faculty f
    WHERE f.FacultyID = @FaculttyID
)
    insert into Faculty
     ()
END

INSERT into BookingService 
    (BookingID, ServiceID,Quantity,TotalCost)
    SELECT 
    @bookingID,
    @serviceID,
    @quantity,
    @quantity * s.UnitPrice
     FROM Service s 
     WHERE s.ServiceID = @serviceID

     SELECT * from Program