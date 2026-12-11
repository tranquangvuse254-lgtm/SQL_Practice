
SELECT u.UniversityName, r.RankingID, r.AgencyID, r.RankingYear,
MIN(rd.Score) min, 
MAX(rd.Score) max
from University u
 left JOIN Ranking r on r.UniversityID = u.UniversityID 
 and r.RankingYear = 2024
 JOIN Country c on c.CountryCode = u.CountryCode
left JOIN RankingDetail rd on rd.RankingID = r.RankingID
where c.CountryName in ('Vietnam', 'France', 'United States')
group by u.UniversityName, r.RankingID, r.AgencyID, r.RankingYear
ORDER BY u.UniversityName, r.RankingID desc