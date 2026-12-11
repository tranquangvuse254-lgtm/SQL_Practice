

CREATE PROCEDURE listArtistByYear
    @year INT
AS
BEGIN
    with x as (
        SELECT a.Country,
        a.ID,
        a.Name,
        COUNT(pl.ID) cnt
        from Artists a
        JOIN Albums al on a.ID = al.ArtistID
        join Tracks t on t.AlbumID = al.ID
        left JOIN PlaylistTracks plt on plt.TrackID = t.ID
        left JOIN Playlists pl on pl.ID = plt.PlaylistID
        and YEAR(plt.AddedDate) = @year
        group by a.Country,
        a.ID,
        a.Name
    ) ,
    y as (
        SELECT x.Country,
        x.Name,
        x.ID
        , x.cnt,
        RANK() over(
            partition by x.Country
            ORDER BY x.cnt desc
        ) r
        from x
    )
    SELECT y.Country,
    y.ID as ArtistID, 
    y.Name as ArtistName,
    isnull(y.cnt,0) as TotalPlaylistAdditionsInYear
     FROM y
     WHERE y.r = 1
     ORDER BY y.ID
end;

EXECUTE listArtistByYear 2023