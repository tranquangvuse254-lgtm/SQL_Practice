SELECT distinct g.GenreID,
g.GenreName
from Genres g 
JOIN Books b 
    on b.GenreID = g.GenreID 
    and b.PublicationYear > 1980
join BookCopies bc 
    on bc.BookID = b.BookID
join LoanDetails ld 
    on ld.CopyID = bc.CopyID 
 where EXISTS (
    SELECT 1
 from Genres g 
JOIN Books b
    on b.GenreID = g.GenreID
join BookCopies bc 
    on bc.BookID = b.BookID
join LoanDetails ld 
    on ld.CopyID = bc.CopyID
)
ORDER BY g.GenreName


