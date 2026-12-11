with x as (
SELECT a.Country,
al.ID,
al.Title,
t.ID[TrackID]
FROM Artists a 
JOIN Albums al on a.ID = al.ArtistID
JOIN Tracks t on t.AlbumID = al.ID
JOIN PlaylistTracks plt on plt.TrackID =t.ID
),
y as (
    SELECT top 1 plt.TrackID,
     COUNT(pl.ID) cnt1
    from PlaylistTracks plt 
    JOIN Playlists pl on plt.PlaylistID = pl.ID
    group by plt.TrackID
    ORDER BY cnt1
),
z as (
    SELECT top 1 plt.TrackID
    , COUNT(pl.ID) cnt2
    from PlaylistTracks plt 
    JOIN Playlists pl on plt.PlaylistID = pl.ID
    WHERE YEAR(pl.CreatedAt) = '2023'
    group by plt.TrackID
    ORDER BY cnt2
)
SELECT x.Country,
x.ID,
x.Title,
y.cnt1,
z.cnt2
FROM x 
JOIN y on y.TrackID = x.TrackID
LEFT JOIN z on z.TrackID = x.TrackID

SELECT
        ar.Country,
        al.ID AS AlbumID,
        al.Title AS AlbumTitle,
        COUNT(pt.TrackId) AS TotalPlaylistAdditions
    FROM Artists ar
    JOIN Albums al ON al.ArtistID = ar.ID
    JOIN Tracks t ON t.AlbumID = al.ID
    LEFT JOIN PlaylistTracks pt ON pt.TrackId = t.ID
    GROUP BY ar.Country, al.ID, al.Title







