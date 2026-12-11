
SELECT distinct g.GenreID,
g.GenreName
from Genres g 
join Books b on b.GenreID = g.GenreID
join BookCopies bc on bc.BookID = b.BookID
join LoanDetails ld on ld.CopyID = bc.CopyID
JOIN Loans l on l.LoanID =ld.LoanID
WHERE b.PublicationYear > 1980 
group by g.GenreID,
g.GenreName

SELECT DISTINCT
    g.GenreID,
    g.GenreName
FROM Genres g
JOIN Books b
    ON b.GenreID = g.GenreID
JOIN BookCopies bc
    ON bc.BookID = b.BookID
JOIN LoanDetails ld
    ON ld.CopyID = bc.CopyID
WHERE b.PublicationYear > 1980
ORDER BY g.GenreName ASC;