SELECT g.GenreID,
g.GenreName,
ISNULL(x.cnt, 0)
from Genres G
LEFT JOIN (
select b.GenreID, COUNT(bc.BookID) cnt
from Books b 
join BookCopies bc on bc.BookID = b.BookID
WHERE b.PublicationYear > 1980
GROUP BY b.GenreID
) x on g.GenreID = x.GenreID
ORDER BY
x.cnt desc,
g.GenreName