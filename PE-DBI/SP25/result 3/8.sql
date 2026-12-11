CREATE PROCEDURE GetTopUniversities 
@AgencyName NVARCHAR(150),
@RankingYear int,
@TopN int
as BEGIN
with getU as (
SELECT sum(r.Score) sum,
r.RankingYear,
c.CountryName,
u.UniversityName ,
ra.AgencyName
FROM RankingAgency ra 
join Ranking r on ra.AgencyID = r.AgencyID
join University u ON u.UniversityID = r.UniversityID
join Country c on c.CountryCode = u.CountryCode
GROUP BY
r.RankingYear,
c.CountryName,
u.UniversityName ,
ra.AgencyName
)
SELECT top (@TopN) gu.AgencyName,
gu.RankingYear,
gu.UniversityName,
gu.CountryName,
gu.[sum]
from getU gu
WHERE gu.[sum] = (
    select max(g.[sum]) from getU g
) 
and gu.AgencyName = @AgencyName
and gu.RankingYear = @RankingYear 
END

execute GetTopUniversities 'QS World University Rankings', 2024, 2




