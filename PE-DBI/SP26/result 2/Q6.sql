WITH x as (
    SELECT a.ID,
    a.Name,
    al.ID [AlbumID]
    FROM Artists a 
    JOIN Albums al on a.ID = al.ArtistID
    WHERE a.Country = 'Canada'
),
y as (
    SELECT a.ArtistID,
    COUNT(t.ID) cnt,
    a.Title,
    a.ID
    FROM Albums A
    JOIN Tracks t on a.ID = t.AlbumID
    GROUP BY a.ArtistID,
    a.Title,
    a.ID
),
z as (
    SELECT y.ArtistID,
    y.ID,
    y.cnt,
    y.Title,
    RANK() OVER(
        partition by ArtistID
        ORDER BY cnt desc
    ) r
    FROM y 
    
)
SELECT x.ID,
x.Name,
x.AlbumID,
z.Title,
z.cnt
from x 
JOIN z on x.ID = z.ArtistID
AND x.AlbumID = z.ID
WHERE r = 1





