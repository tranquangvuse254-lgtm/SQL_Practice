with getYear as (
    SELECT YEAR(l.LoanDate) [year],
    MONTH(l.LoanDate) [month],
    COUNT( l.LoanID) cnt
    from Loans l 
    GROUP BY YEAR(l.LoanDate),
    MONTH(l.LoanDate) 
),
maxx as (
    SELECT [year],
    [month],
    cnt,
    RANK() OVER(
        partition by [year] ORDER BY [cnt] desc
    ) as r
    from getYear
)
select [year],
[month],
cnt 
from maxx 
WHERE r = 1
ORDER BY [year] , 
[month] 

SELECT * from Loans
WHERE YEAR(LoanDate) = 2020
