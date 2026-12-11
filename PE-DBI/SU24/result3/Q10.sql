UPDATE Books
set GenreID = (
    select GenreID
    FROM Genres 
    WHERE GenreName = 'Romance'
)
WHERE Title = 'The Castle'

select * from Genres
WHERE GenreName = 'Romance'

SELECT * from Books
WHERE Title = 'The Castle'