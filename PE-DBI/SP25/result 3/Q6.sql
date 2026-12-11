with getUniversity as (
    SELECT u.UniversityName,
    f.FacultyName,
    f.FacultyID,
    COUNT(r.RankingID) cnt
    FROM University U
    JOIN Ranking r on r.UniversityID = u.UniversityID
    JOIN Country c on c.CountryCode  = u.CountryCode
    join Faculty f on f.UniversityID = u.UniversityID
    WHERE c.CountryName = 'Vietnam'
    group by u.UniversityName,
    f.FacultyName,
    f.FacultyID
),
getmax as (
    SELECT MAX(g.cnt) max
     from getUniversity g
)
SELECT gu.UniversityName,
gu.FacultyName
 from getUniversity gu
  cross join getmax gm
  WHERE gu.cnt = gm.[max]
  ORDER BY UniversityName desc,
  gu.FacultyID 


SELECT x.UniversityName from(
  SELECT u.UniversityName,
    f.FacultyName,
    f.FacultyID,
    COUNT(r.RankingID) cnt
    FROM University U
    JOIN Ranking r on r.UniversityID = u.UniversityID
    JOIN Country c on c.CountryCode  = u.CountryCode
    join Faculty f on f.UniversityID = u.UniversityID
    WHERE c.CountryName = 'Vietnam'
    group by u.UniversityName,
    f.FacultyName,
    f.FacultyID ) x
    having x.cnt = MAX(x.cnt)

  