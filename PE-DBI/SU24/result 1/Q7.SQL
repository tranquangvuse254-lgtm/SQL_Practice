with male as (
SELECT g.GenreID,
COUNT(distinct l.MemberID) NumberOfMaleMembers
from Genres g
 join Books b on b.GenreID = g.GenreID 
 JOIN BookCopies bc on bc.BookID = b.BookID
join LoanDetails ld on ld.CopyID = bc.CopyID
JOIN Loans l on l.LoanID = ld.LoanID
JOIN Members m on m.MemberID = l.MemberID 
where YEAR(l.LoanDate) = 2020 and m.Sex = 'Male'
group by 
 g.GenreID
),

female as (
SELECT g.GenreID,
COUNT(distinct l.MemberID) NumberOfFemaleMembers
from Genres g
 join Books b on b.GenreID = g.GenreID
 JOIN BookCopies bc on bc.BookID = b.BookID
join LoanDetails ld on ld.CopyID = bc.CopyID
JOIN Loans l on l.LoanID = ld.LoanID
JOIN Members m on m.MemberID = l.MemberID 
WHERE YEAR(l.LoanDate) = 2020 and m.Sex = 'Female'
group by 
 g.GenreID
)
SELECT
 gn.GenreID,
gn.GenreName,
isnull( ml.NumberOfMaleMembers, 0),
ISNULL(f.NumberOfFemaleMembers, 0)
 from Genres gn
 LEFT JOIN male ml on gn.GenreID = ml.GenreID
 LEFT JOIN female f on f.GenreID = gn.GenreID












 