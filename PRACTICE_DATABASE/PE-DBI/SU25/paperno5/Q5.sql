SELECT 
    u.UniversityName,
    r.RankingID,
    r.RankingYear,
    ISNULL(criterion_count.NumberOfCriterion, 0) AS NumberOfCriterion,
    criterion_count.AverageScore
FROM University u
INNER JOIN Country c ON u.CountryCode = c.CountryCode
LEFT JOIN Ranking r ON u.UniversityID = r.UniversityID AND r.RankingYear = 2024
LEFT JOIN (
    SELECT 
        r.RankingID,
        COUNT(rd.CriterionID) AS NumberOfCriterion,
        AVG(rd.Score) AS AverageScore
    FROM Ranking r
    INNER JOIN RankingDetail rd ON r.RankingID = rd.RankingID
    WHERE r.RankingYear = 2024
    GROUP BY r.RankingID
) criterion_count ON r.RankingID = criterion_count.RankingID
WHERE c.CountryName IN ('Vietnam', 'United Kingdom', 'United States')
ORDER BY u.UniversityName ASC, r.RankingID ASC;
