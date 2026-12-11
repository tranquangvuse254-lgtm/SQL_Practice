INSERT into Ranking(RankingID, RankingYear, Score,UniversityID, AgencyID)
VALUES (
(SELECT max(RankingID) + 1
from Ranking r),
2025,
67.25,
(select u.UniversityID
 from University u
 WHERE u.UniversityName = 'FPT University'),
 (SELECT ra.AgencyID
 from RankingAgency ra
 WHERE ra.AgencyName = 'QS World University Rankings')
)
SELECT * from Ranking
DELETE from Ranking
WHERE RankingID = 101

