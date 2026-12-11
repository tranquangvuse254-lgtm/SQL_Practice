WITH GlobalHighest AS (
    SELECT 
        ra.AgencyID,
        ra.AgencyName,
        MAX(r.Score) AS GlobalHighestScore
    FROM RankingAgency ra
    INNER JOIN Ranking r ON ra.AgencyID = r.AgencyID
    WHERE r.RankingYear = 2024
    GROUP BY ra.AgencyID, ra.AgencyName
),
GlobalTopUniversity AS (
    SELECT 
        gh.AgencyID,
        gh.AgencyName,
        gh.GlobalHighestScore,
        u.UniversityName AS FirstGlobalUniversity,
        ROW_NUMBER() OVER (PARTITION BY gh.AgencyID ORDER BY u.UniversityName) AS rn
    FROM GlobalHighest gh
    INNER JOIN Ranking r ON gh.AgencyID = r.AgencyID AND gh.GlobalHighestScore = r.Score
    INNER JOIN University u ON r.UniversityID = u.UniversityID
    WHERE r.RankingYear = 2024
),
VietnameseHighest AS (
    SELECT 
        ra.AgencyID,
        MAX(r.Score) AS VietnameseHighestScore
    FROM RankingAgency ra
    INNER JOIN Ranking r ON ra.AgencyID = r.AgencyID
    INNER JOIN University u ON r.UniversityID = u.UniversityID
    INNER JOIN Country c ON u.CountryCode = c.CountryCode
    WHERE r.RankingYear = 2024 AND c.CountryName = 'Vietnam'
    GROUP BY ra.AgencyID
),
VietnameseTopUniversity AS (
    SELECT 
        vh.AgencyID,
        vh.VietnameseHighestScore,
        u.UniversityName AS FirstVietnameseUniversity,
        ROW_NUMBER() OVER (PARTITION BY vh.AgencyID ORDER BY u.UniversityName) AS rn
    FROM VietnameseHighest vh
    INNER JOIN Ranking r ON vh.AgencyID = r.AgencyID AND vh.VietnameseHighestScore = r.Score
    INNER JOIN University u ON r.UniversityID = u.UniversityID
    INNER JOIN Country c ON u.CountryCode = c.CountryCode
    WHERE r.RankingYear = 2024 AND c.CountryName = 'Vietnam'
)
SELECT 
    gtu.AgencyID,
    gtu.AgencyName,
    gtu.FirstGlobalUniversity,
    gtu.GlobalHighestScore,
    vtu.FirstVietnameseUniversity,
    vtu.VietnameseHighestScore
FROM GlobalTopUniversity gtu
LEFT JOIN VietnameseTopUniversity vtu ON gtu.AgencyID = vtu.AgencyID AND vtu.rn = 1
WHERE gtu.rn = 1
ORDER BY gtu.AgencyName;


SELECT
    ra.AgencyID,
    ra.AgencyName,

    g.FirstGlobalUniversity,
    g.GlobalHighestScore,

    v.FirstVietnameseUniversity,
    v.VietnameseHighestScore

FROM RankingAgency ra

OUTER APPLY (
    SELECT TOP 1
        u.UniversityName AS FirstGlobalUniversity,
        r.Score AS GlobalHighestScore
    FROM Ranking r
    JOIN University u
        ON r.UniversityID = u.UniversityID
    WHERE r.AgencyID = ra.AgencyID
      AND r.RankingYear = 2024
    ORDER BY
        r.Score DESC,
        u.UniversityName ASC
) g

OUTER APPLY (
    SELECT TOP 1
        u.UniversityName AS FirstVietnameseUniversity,
        r.Score AS VietnameseHighestScore
    FROM Ranking r
    JOIN University u
        ON r.UniversityID = u.UniversityID
    JOIN Country c
        ON u.CountryCode = c.CountryCode
    WHERE r.AgencyID = ra.AgencyID
      AND r.RankingYear = 2024
      AND c.CountryName = 'Vietnam'
    ORDER BY
        r.Score DESC,
        u.UniversityName ASC
) v

ORDER BY ra.AgencyName ASC;