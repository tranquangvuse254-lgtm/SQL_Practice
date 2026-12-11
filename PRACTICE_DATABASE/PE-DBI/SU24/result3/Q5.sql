SELECT
g.GenreID,
g.GenreName,
isnull(sum(x.cnt),0) NumberOfBookCopies
 FROM Genres g
 JOIN Books b 
    on b.GenreID = g.GenreID
LEFT JOIN (
SELECT bc.BookID,
 COUNT(bc.CopyID) cnt
from BookCopies bc
group by bc.BookID
) x on x.BookID = b.BookID
and b.PublicationYear >= 1980
group by 
g.GenreID,
g.GenreName
ORDER BY 
NumberOfBookCopies desc,
g.GenreName 





