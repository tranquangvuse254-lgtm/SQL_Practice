CREATE or ALTER PROCEDURE GetTopUniversities
@AgencyName NVARCHAR(150),
@RankingYear int,
@TopN INT
AS
BEGIN
SELECT top (@TopN) ra.AgencyName,
x.RankingYear,
x.UniversityName,
x.CountryName,
x.[sum] Score
FROM RankingAgency ra
JOIN (
SELECT SUM(r.Score) sum,
r.AgencyID,
r.RankingYear,
u.UniversityName,
c.CountryName
from Ranking R
JOIN University u 
    on r.UniversityID = u.UniversityID
JOIN Country c 
    on c.CountryCode = u.CountryCode
WHERE r.RankingYear = @RankingYear
GROUP BY 
r.AgencyID,
r.RankingYear,
u.UniversityName,
c.CountryName

) x on x.AgencyID = ra.AgencyID
WHERE ra.AgencyName = @AgencyName
ORDER BY x.[sum] desc
END

execute GetTopUniversities 'QS World University Rankings', 2024, 2

