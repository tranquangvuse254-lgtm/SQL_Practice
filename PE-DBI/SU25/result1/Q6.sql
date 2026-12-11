with countRank as (
    SELECT u.UniversityName , f.FacultyName,f.FacultyID,
    count(r.RankingID) cnt
    from University u
    join Country c on u.CountryCode = c.CountryCode
    join Ranking r on r.UniversityID = u.UniversityID
    join Faculty f on f.UniversityID = u.UniversityID
    where c.CountryName = 'Vietnam'
    GROUP BY u.UniversityName, f.FacultyName, f.FacultyID
),
maxCount as (
    select max(cnt) max
     from countRank
)
SELECT rr.UniversityName, rr.FacultyName
 from countRank rr cross join maxCount m 
 where rr.cnt = m.[max]
 ORDER BY  rr.UniversityName DESC,
    rr.FacultyID ASC;





