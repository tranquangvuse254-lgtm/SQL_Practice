SELECT a.Title,
a.ReleaseYear,
t.ID,
t.Title,
g.Name,
pl.Title,
pl.CreatedAt
from  Albums A
 JOIN Tracks t on a.ID = t.AlbumID
 JOIN Genres g on g.ID = t.GenreID
LEFT JOIN PlaylistTracks plt on t.ID = plt.TrackID
LEFT JOIN Playlists pl on pl.ID = plt.PlaylistID
where g.Name = 'Rock'  and a.ReleaseYear > 2020
ORDER BY pl.Title desc, t.Title







