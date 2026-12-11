SELECT
    art.ID AS ArtistID,
    art.Name AS ArtistName,
    ab.ID AS AlbumID,
    ab.Title AS AlbumTitle,
    COUNT(tr.ID) AS NumberOfTracks
FROM Artists art
JOIN Albums ab ON ab.ArtistID = art.ID
JOIN Tracks tr ON tr.AlbumID = ab.ID
WHERE art.Country = 'Canada'
GROUP BY
    art.ID,
    art.Name,
    ab.ID,
    ab.Title
HAVING COUNT(tr.ID) = (
    SELECT MAX(x.NumberOfTracks)
    FROM (
        SELECT
            COUNT(t.ID) AS NumberOfTracks
        FROM Albums a
        JOIN Tracks t ON t.AlbumID = a.ID
        WHERE a.ArtistID = art.ID
        GROUP BY a.ID
    ) x
)
ORDER BY art.ID;


