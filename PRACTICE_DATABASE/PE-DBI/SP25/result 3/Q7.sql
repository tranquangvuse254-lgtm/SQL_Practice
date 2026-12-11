with globalU as (
    SELECT ra.AgencyID,
    ra.AgencyName,
    u.UniversityName,
    COUNT(r.Score) cnt
    FROM University u
    join Ranking r on r.UniversityID = u.UniversityID
    JOIN RankingAgency ra on r.AgencyID = ra.AgencyID
    WHERE r.RankingYear = 2024
    group by 
    ra.AgencyID,
    ra.AgencyName,
    u.UniversityName
    
),
globalScore as (
    SELECT max(gu.cnt) max1
     from globalU gu
),
VNU as (
    SELECT ra.AgencyID,
    ra.AgencyName,
    u.UniversityName,
    COUNT(r.Score) cnt
    FROM University u
    join Ranking r on r.UniversityID = u.UniversityID
    JOIN RankingAgency ra on r.AgencyID = ra.AgencyID
    join Country c on c.CountryCode = u.CountryCode
    WHERE c.CountryName = 'VietName' and r.RankingYear = 2024
    group by 
    ra.AgencyID,
    ra.AgencyName,
    u.UniversityName
),
VNScore as (
    SELECT max(v.cnt) max2
    from VNU v
)
SELECT glu.AgencyID,
glu.AgencyName,
glu.UniversityName,
glu.cnt,
vn.UniversityName,
vn.cnt 
from globalU glu
LEFT JOIN VNU vn on glu.AgencyID = vn.AgencyID
WHERE glu.cnt = 