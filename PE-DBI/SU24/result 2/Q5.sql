
SELECT m.MemberID,
m.MemberName,
m.Sex,
isnull(x.cnt,0) NumberOfBookCopies
from Members m 
LEFT JOIN (
SELECT l.MemberID,
 COUNT(bc.CopyID) cnt
from BookCopies bc
LEFT JOIN LoanDetails ld on ld.CopyID = bc.CopyID
LEFT JOIN Loans l on l.LoanID = ld.LoanID
and year(l.LoanDate) = 2020
group by l.MemberID
) x on x.MemberID = m.MemberID
WHERE m.Sex = 'Female'
ORDER BY x.cnt desc,
 m.MemberName
