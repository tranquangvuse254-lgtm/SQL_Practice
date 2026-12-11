CREATE PROCEDURE GetTopUniversities
    @AgencyName NVARCHAR(150),
    @RankingYear INT,
    @TopN INT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT TOP (@TopN)
        ra.AgencyName,
        r.RankingYear,
        u.UniversityName,
        c.CountryName,
        r.Score
    FROM RankingAgency ra
    INNER JOIN Ranking r ON ra.AgencyID = r.AgencyID
    INNER JOIN University u ON r.UniversityID = u.UniversityID
    INNER JOIN Country c ON u.CountryCode = c.CountryCode
    WHERE ra.AgencyName = @AgencyName
        AND r.RankingYear = @RankingYear
    ORDER BY r.Score DESC;
END
