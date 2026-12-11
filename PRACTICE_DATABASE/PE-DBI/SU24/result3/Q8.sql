CREATE or alter proc insertAuthor 
@authorID int,
@authorName NVARCHAR(100),
@country NVARCHAR(100),
@sex NVARCHAR(10),
@yearOfBirth int 
AS
BEGIN 
if not exists (
    SELECT 1
    from Authors a
    WHERE a.AuthorID = @authorID
    )
    BEGIN
    INSERT into Authors (AuthorID, AuthorName, Country, Sex, YearOfBirth)
    VALUES (
        @authorID ,
        @authorName ,
        @country ,
        @sex ,
        @yearOfBirth 
    )
    END
END

exec insertAuthor
@authorID = 100,
@authorName = 'Guillaum Musso',
@country = 'France',
@sex = 'Male',
@yearOfBirth = 1975;

exec insertAuthor
@authorID = 1,
@authorName = 'David Lodge',
@country = 'United States',
@sex = 'Male',
@yearOfBirth = 1908;