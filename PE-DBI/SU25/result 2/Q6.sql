SELECT  u.UniversityID ,u.UniversityName, f.FacultyName
 from University U 
 join Faculty f 
 on f.UniversityID = u.UniversityID
join 
(SELECt r.UniversityID, sum(r.Score) total
 from Ranking R
 join RankingAgency ra on ra.AgencyID = r.AgencyID
 WHERE r.RankingYear = 2024 and ra.AgencyName = 'QS World University Rankings'
 GROUP BY r.UniversityID
) d
 on d.UniversityID = u.UniversityID
where d.total = 
(SELECT MAX(x.[sum])
 from 
(SELECt r.UniversityID, sum(r.Score) sum
 from Ranking R
 join RankingAgency ra on ra.AgencyID = r.AgencyID
 WHERE r.RankingYear = 2024 and ra.AgencyName = 'QS World University Rankings'
 GROUP by r.UniversityID
) x
)








