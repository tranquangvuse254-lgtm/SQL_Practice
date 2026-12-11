CREATE TRIGGER PreventDuplicateRanking
ON Ranking
INSTEAD OF INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        INNER JOIN Ranking r ON i.UniversityID = r.UniversityID 
                            AND i.AgencyID = r.AgencyID 
                            AND i.RankingYear = r.RankingYear
    )
    BEGIN
        PRINT 'Insert operation ignored due to duplicate ranking (same UniversityID, AgencyID, and RankingYear)';
        RETURN;
    END
    INSERT INTO Ranking (RankingID, UniversityID, AgencyID, RankingYear, Score)
    SELECT RankingID, UniversityID, AgencyID, RankingYear, Score
    FROM inserted;
    
    PRINT CAST(@@ROWCOUNT AS VARCHAR(10)) + ' row(s) inserted successfully';
END
