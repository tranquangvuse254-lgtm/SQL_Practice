

SELECT a.Title,
a.ReleaseYear,
t.ID,
t.Title,
g.Name,
pl.Title,
plt.AddedDate
FROM Albums A
JOIN Tracks t on t.AlbumID = a.ID
JOIN Genres g on g.ID = t.GenreID
LEFT JOIN PlaylistTracks plt on t.ID = plt.TrackID
left JOIN Playlists pl on pl.ID = plt.PlaylistID
WHERE g.Name = 'Rock' 
and a.ReleaseYear > 2020