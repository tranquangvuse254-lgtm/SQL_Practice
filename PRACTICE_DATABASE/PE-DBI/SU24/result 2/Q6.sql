with yearr as (
    SELECT 
    YEAR(l.LoanDate) [year],
    m.MemberID,
    m.MemberName,
    COUNT(l.LoanID) cnt
    FROM Members m 
    JOIN Loans L on l.MemberID = m.MemberID
    group by YEAR(l.LoanDate) ,
    m.MemberID,
    m.MemberName
),
maxx as (
    SELECT 
    *,
    rank() OVER( partition by [year] 
    ORDER BY cnt desc) r
    from yearr y
)
SELECT x.[year],
x.MemberID,
x.MemberName,
x.cnt
from maxx x
WHERE x.r = 1




WITH yearr AS (
    SELECT
        YEAR(l.LoanDate) AS [Year],
        m.MemberID,
        m.MemberName,
        COUNT(l.LoanID) AS NumberOfLoans
    FROM Members m
    JOIN Loans l ON l.MemberID = m.MemberID
    GROUP BY
        YEAR(l.LoanDate),
        m.MemberID,
        m.MemberName
),
maxx AS (
    SELECT
        *,
        RANK() OVER (
            PARTITION BY [Year]
            ORDER BY NumberOfLoans DESC
        ) AS r
    FROM yearr
)
SELECT
    [Year],
    MemberID,
    MemberName,
    NumberOfLoans
FROM maxx
WHERE r = 1
ORDER BY
    [Year] ASC,
    MemberName ASC;
