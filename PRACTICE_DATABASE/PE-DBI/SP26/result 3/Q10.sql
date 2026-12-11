
INSERT INTO PlaylistTracks (TrackID, AddedDate, PlaylistID)
SELECT
    t.ID,
    '20260205',
    11
FROM Tracks t
JOIN Albums a
    ON t.AlbumID = a.ID
WHERE a.Title = 'Heartbreaker'

    SELECT * from PlaylistTracks
    SELECT * from Albums
    WHERE Title = 'Heartbreaker'
    SELECT * from Tracks
    