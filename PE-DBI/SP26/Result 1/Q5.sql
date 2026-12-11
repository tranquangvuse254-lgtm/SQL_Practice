SELECT ar.ID,
ar.Name,
ar.Gender,
ar.Country,
ISNULL(x.NumberOfAlbums, 0)  c1,
ISNULL(x.RockTrackCount, 0)  c2
FROM Artists AR
left join
(
select 
a.ArtistID,
COUNT(CASE WHEN g.Name = 'Rock' THEN 1 END) AS RockTrackCount,
COUNT(DISTINCT a.ID) AS NumberOfAlbums
from Tracks t 
 join Albums a on t.AlbumID = a.ID
join Genres g on g.ID = t.GenreID
WHERE a.ReleaseYear BETWEEN 2020 AND 2024
group by a.ArtistID
) x on x.ArtistID = ar.ID


SELECT
    ar.ID AS ArtistID,
    ar.Name,
    ar.Gender,
    ar.Country,
    ISNULL(x.NumberOfAlbums, 0) AS NumberOfAlbums,
    ISNULL(x.NumberOfTracks, 0) AS NumberOfTracks
FROM Artists ar
LEFT JOIN (
    SELECT
        a.ArtistID,
        COUNT(DISTINCT a.ID) AS NumberOfAlbums,
        COUNT(CASE WHEN g.Name = 'Rock' THEN 1 END) AS NumberOfTracks
    FROM Albums a
    LEFT JOIN Tracks t ON t.AlbumID = a.ID
    LEFT JOIN Genres g ON g.ID = t.GenreID
    WHERE a.ReleaseYear BETWEEN 2020 AND 2024
    GROUP BY a.ArtistID
) x ON x.ArtistID = ar.ID
ORDER BY ar.ID;