with GlobalHighest as (
    select
    ra.AgencyID,
     ra.AgencyName, 
    max(r.Score) as Globalhightest
    from Ranking r
    join RankingAgency ra on ra.AgencyID = r.AgencyID
    where r.RankingYear = 2024
    group by  ra.AgencyName, ra.AgencyID
),
GlobalTopUniversity as (
    SELECT 
    gh.AgencyID, 
    gh.AgencyName,
    u.UniversityName as FirstGlobalUniversity,
    gh.Globalhightest,
    ROW_NUMBER() OVER (
    PARTITION BY gh.AgencyID
    ORDER BY u.UniversityName
) as rn
    FROM GlobalHighest gh
    join Ranking r on r.AgencyID = gh.AgencyID
    join University u on u.UniversityID = r.UniversityID
    WHERE r.RankingYear =2024
),
VietNamHightest as(
    SELECT 
    ra.AgencyID,
    ra.AgencyName,
    max(r.Score) VietnamHightest
    from Ranking r 
    JOIN RankingAgency ra on r.AgencyID =ra.AgencyID
    JOIN University u on u.UniversityID = r.UniversityID
    join Country c on c.CountryCode = u.CountryCode
    WHERE r.RankingYear = 2024 and c.CountryName = 'VietNam'
    group by ra.AgencyID, ra.AgencyName
),
VietNamTopUniversity as (
    SELECT 
     vnh.AgencyID,
    vnh.AgencyName,
     u.UniversityName,
    vnh.VietnamHightest,
    ROW_NUMBER() OVER (
    PARTITION BY vnh.AgencyID
    ORDER BY u.UniversityName
) as rn
    from VietNamHightest vnh 
    join Ranking r on r.AgencyID = vnh.AgencyID
    join University u on u.UniversityID = r.UniversityID
    join Country c on c.CountryCode = u.CountryCode
    where r.RankingYear = 2024 and c.CountryName = 'VietNam' 
)
    SELECT 
     gtu.AgencyID,
    gtu.AgencyName,
    gtu.FirstGlobalUniversity,
    gtu.Globalhightest,
    vntu.UniversityName,
    vntu.VietnamHightest
    from GlobalTopUniversity as gtu
    LEFT JOIN VietNamTopUniversity as vntu on gtu.AgencyID = vntu.AgencyID
    and  vntu.rn =1 
    where gtu.rn = 1
    ORDER BY gtu.AgencyName;
