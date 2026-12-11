create or alter PROCEDURE InsertProgram
@FacultyID int,
@ProgramName NVARCHAR(150),
@DegreeType NVARCHAR(50),
@DurationYears INT
AS BEGIN
    if not exists(
        SELECT 1 
        from Faculty
        WHERE FacultyID = @FacultyID
    )
        BEGIN 
        return;
        END

    INSERT into Program (ProgramID, FacultyID, ProgramName, DegreeType, DurationYears)
    VALUES (
        (select MAX(ProgramID) + 1 from Program),
        @FacultyID,
        @ProgramName,
        @DegreeType,
        @DurationYears
    )
    
END

EXEC InsertProgram
@FacultyID = 86,
@ProgramName = N'Software Engineering',
@DegreeType = N'Bachelor''s',
@DurationYears = 4
SELECT * from Program