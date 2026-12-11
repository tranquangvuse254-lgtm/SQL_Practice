select u.UniversityName, x.RankingID,x.cnt, x.RankingYear, AVG(x.Score)
 from University u 
 LEFT JOIN Country ct on ct.CountryCode = u.CountryCode
left join
(select r.RankingID, r.RankingYear, rd.Score, r.UniversityID, 
COUNT(rc.CriterionID) cnt
 from Ranking r 
 left join RankingCriterion rc on r.AgencyID = rc.AgencyID 
 left join RankingDetail rd on rd.RankingID = r.RankingID
 where r.RankingYear = 2024 
 GROUP BY r.RankingID, r.RankingYear,rd.Score, r.UniversityID) x 
 on u.UniversityID = x.UniversityID
 WHERE ct.CountryName  in ( 'Vietnam', 'United Kingdom', 'United States')
 GROUP by  u.UniversityName, x.RankingID, x.RankingYear, x.cnt


