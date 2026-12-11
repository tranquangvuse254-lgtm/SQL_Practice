SELECT b.BookID,
b.Title,
b.PublicationYear,
a.AuthorID,
a.AuthorName,
a.Country
from Books b
JOIN Authors a
    on a.AuthorID = b.AuthorID
WHERE b.PublicationYear <= 1920
and a.Country = 'United Kingdom'