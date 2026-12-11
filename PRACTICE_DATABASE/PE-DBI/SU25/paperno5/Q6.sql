WITH FacultyRankingCount AS (
    SELECT 
        u.UniversityName,
        f.FacultyName,
        COUNT(r.RankingID) AS RankingCount
    FROM University u
    INNER JOIN Country c ON u.CountryCode = c.CountryCode
    INNER JOIN Faculty f ON u.UniversityID = f.UniversityID
    INNER JOIN Ranking r ON u.UniversityID = r.UniversityID
    WHERE c.CountryName = 'Vietnam'
    GROUP BY u.UniversityName, f.FacultyName
),
MaxRankingCount AS (
    SELECT MAX(RankingCount) AS MaxCount
    FROM FacultyRankingCount
)
SELECT 
    frc.UniversityName,
    frc.FacultyName
FROM FacultyRankingCount frc
CROSS JOIN MaxRankingCount mrc
WHERE frc.RankingCount = mrc.MaxCount
ORDER BY 
    CASE 
        WHEN frc.UniversityName LIKE '%Vietnam National University%' THEN 1
        WHEN frc.UniversityName LIKE '%FPT University%' THEN 2
        ELSE 3
    END,
    frc.FacultyName;
