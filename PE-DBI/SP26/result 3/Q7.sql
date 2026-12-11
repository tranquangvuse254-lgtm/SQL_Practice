with x as (
    SELECT 
a.Country,
al.ID,
al.Title,
count(plt.TrackID) TotalPlaylistAdditions,
SUM(
    case 
        when YEAR(plt.AddedDate) = 2024 then 1
        else 0
    end
) TotalPlaylistAdditionsIn2024
from Artists a
join Albums al 
    on al.ArtistID = a.ID
JOIN Tracks t 
    on t.AlbumID = al.ID
join PlaylistTracks plt 
    on plt.TrackID = t.ID
JOIN Playlists pl 
    on pl.ID = plt.PlaylistID
group by 
a.Country,
al.ID,
al.Title
),
-- CountryMax AS (
-- SELECT
-- Country,
-- MAX(TotalPlaylistAdditions) AS MaxTotal,
-- MAX(TotalPlaylistAdditionsIn2024) AS Max2024
-- FROM x
-- GROUP BY Country
-- ) cach group theo country
rankAlbum as (
    SELECT *,
    RANK() OVER(
        partition by Country
        ORDER BY TotalPlaylistAdditions DESC
    ) rank1,
    RANK() OVER(
        partition by Country
        ORDER BY TotalPlaylistAdditionsIn2024 DESC
    ) rank2
    from x
 )
 SELECT ra.Country,
 ra.ID,
 ra.Title,
 ra.TotalPlaylistAdditions,
 ra.TotalPlaylistAdditionsIn2024
 from rankAlbum ra
 WHERE ra.rank1 = 1 
 and ra.rank2 = 1



 WITH AlbumStats AS (
    SELECT
        ar.Country,
        al.ID AS AlbumID,
        al.Title AS AlbumTitle,
        COUNT(pt.TrackID) AS TotalPlaylistAdditions,
        SUM(
            CASE
                WHEN YEAR(pt.AddedDate) = 2024 THEN 1
                ELSE 0
            END
        ) AS TotalPlaylistAdditionsIn2024
    FROM Artists ar
    JOIN Albums al
        ON ar.ID = al.ArtistID
    JOIN Tracks t
        ON al.ID = t.AlbumID
    JOIN PlaylistTracks pt
        ON t.ID = pt.TrackID
    JOIN Playlists p
        ON pt.PlaylistID = p.ID
    GROUP BY
        ar.Country,
        al.ID,
        al.Title
),
CountryMax AS (
    SELECT
        Country,
        MAX(TotalPlaylistAdditions) AS MaxTotal,
        MAX(TotalPlaylistAdditionsIn2024) AS Max2024
    FROM AlbumStats
    GROUP BY Country
)
SELECT
    a.Country,
    a.AlbumID,
    a.AlbumTitle,
    a.TotalPlaylistAdditions,
    a.TotalPlaylistAdditionsIn2024
FROM AlbumStats a
JOIN CountryMax c
    ON a.Country = c.Country
WHERE a.TotalPlaylistAdditions = c.MaxTotal
  AND a.TotalPlaylistAdditionsIn2024 = c.Max2024
ORDER BY
    a.Country ASC,
    a.AlbumTitle ASC;