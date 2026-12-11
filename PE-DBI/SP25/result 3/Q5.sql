select u.UniversityName,
r.RankingID,
r.RankingYear,
isnull(x.cnt,0),
x.[avg]
from University u
join Country c on c.CountryCode = u.CountryCode
LEFT JOIN Ranking r on r.UniversityID = u.UniversityID
and r.RankingYear = 2024
LEFT JOIN( 
select rd.RankingID
,avg(rd.Score) avg,
count(distinct rc.CriterionID) cnt
 from RankingDetail rd 
 join Ranking r on r.RankingID = rd.RankingID
 join RankingCriterion rc on r.AgencyID = rc.AgencyID
 WHERE r.RankingYear = 2024
 GROUP BY rd.RankingID
) x on x.RankingID = r.RankingID

WHERE c.CountryName in ('Vietnam', 'United Kingdom','United States') 
ORDER BY u.UniversityName,
r.RankingID


