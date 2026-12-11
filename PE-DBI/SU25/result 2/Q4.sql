SELECT u.UniversityName, 
c.CountryName,
r.RankingYear,
ra.AgencyName,
rc.CriterionName,
rd.Score
from University U 
join Country c on u.CountryCode = c.CountryCode
LEFT JOIN Ranking r on r.UniversityID = u.UniversityID and r.RankingYear = 2024
LEFT JOIN RankingDetail rd on rd.RankingID = r.RankingID
LEFT JOIN RankingAgency ra on ra.AgencyID = r.AgencyID
LEFT JOIN RankingCriterion rc on rc.CriterionID = rd.CriterionID

WHERE c.CountryName = 'United Kingdom'
ORDER BY u.UniversityName,
ra.AgencyName,
rc.CriterionName