create or alter PROCEDURE returnTopArtistByYear
@year int 
AS
BEGIN
    WITH x as (
        SELECT
         a.Country,
        a.ID,
        a.Name,
        COUNT(plt.TrackID) TotoalPlaylistadditionsInYear
        FROM Artists A
        JOIN Albums al 
            on a.ID = al.ArtistID
        left JOIN Tracks t 
            on t.AlbumID = al.ID
        left join PlaylistTracks plt
            on plt.TrackID = t.ID
        and year(plt.AddedDate) = @year
        GROUP BY 
         a.Country,
        a.ID,
        a.Name
    ),
    rankAlbum as (
        SELECT *,
        RANK() OVER(
            partition by Country
            ORDER BY TotoalPlaylistadditionsInYear DESC
        ) rank
        from x
    )

    SELECT ra.Country,
    ra.ID,
    ra.Name,
    isnull(ra.TotoalPlaylistadditionsInYear,0)
    FROM rankAlbum ra 
    WHERE ra.[rank] = 1
    ORDER BY ra.ID 
END

EXEC returnTopArtistByYear 2023
