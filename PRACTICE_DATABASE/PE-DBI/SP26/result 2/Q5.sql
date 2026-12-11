with x as (
    SELECT a.ID,
    a.Name,
    a.Gender,
    a.Country
    FROM Artists a
),
y as (
    SELECT a.ArtistID,
    count(a.ID) sum1
    FROM Albums a
    WHERE a.ReleaseYear BETWEEN 2020 and 2024
    GROUP BY a.ArtistID
),
z as (
    SELECT ab.ArtistID,
    count(t.ID) sum2
    FROM Albums AB
    JOIN Tracks t on t.AlbumID = ab.ID
    JOIN Genres g on g.ID = t.GenreID
    WHERE g.Name = 'Rock' and ab.ReleaseYear BETWEEN 2020 and 2024
    GROUP BY ab.ArtistID
)
SELECT x.ID,
x.Name,
x.Gender,
x.Country,
isnull(y.sum1,0),
isnull(z.sum2,0) FROM x
LEFT JOIN y on y.ArtistID = x.ID
LEFT JOIN z on z.ArtistID = y.ArtistID


