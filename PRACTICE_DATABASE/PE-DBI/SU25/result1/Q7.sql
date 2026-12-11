with GlobalHightest as (
    SELECT 
    ra.AgencyID,
     ra.AgencyName, 
     MAX(r.Score) globalHightestScore
     from RankingAgency ra 
     join Ranking r on r.AgencyID = ra.AgencyID
     WHERE r.RankingYear = 2024
     group by ra.AgencyID, ra.AgencyName
),
GlobalTopUniversity as (
    select 
        gh.AgencyID,
        gh.AgencyName,
        gh.globalHightestScore,
        u.UniversityName AS FirstGlobalUniversity,
        ROW_NUMBER() OVER (PARTITION BY gh.AgencyID ORDER BY u.UniversityName) AS rn
    from GlobalHightest gh
    join Ranking r on r.AgencyID = gh.AgencyID
    join University u on u.UniversityID = r.UniversityID
    WHERE r.RankingYear = 2024
),
VietNameHightest as (
    select 
    ra.AgencyID,
    MAX(r.Score) VietNameHightestScore
     from RankingAgency ra
    join Ranking r on r.AgencyID = ra.AgencyID
    join University u on u.UniversityID = r.UniversityID
    join Country c on c.CountryCode =u.CountryCode
    WHERE c.CountryName = 'VietNam' and r.RankingYear = 2024
    GROUP BY ra.AgencyID
),
VietNameTopUniversity as (
    SELECT 
    vh.AgencyID,
    vh.VietNameHightestScore,
    u.UniversityName FirstVietnameseUniversity,
     ROW_NUMBER() OVER (PARTITION BY vh.AgencyID ORDER BY u.UniversityName) AS rn
    from VietNameHightest vh
    JOIN Ranking r on r.AgencyID = vh.AgencyID
    join University u on u.UniversityID = r.UniversityID
    join Country c on c.CountryCode = u.CountryCode
    WHERE r.RankingYear = 2024 and c.CountryName ='VietNam'
)
SELECT 
gtu.AgencyID,
gtu.AgencyName,
gtu.FirstGlobalUniversity,
gtu.globalHightestScore,
vnt.FirstVietnameseUniversity,
vnt.VietNameHightestScore
 from GlobalTopUniversity gtu
left join VietNameTopUniversity vnt on gtu.AgencyID = vnt.AgencyID AND gtu.rn = 1
WHERE gtu.rn = 1
ORDER BY gtu.AgencyName





