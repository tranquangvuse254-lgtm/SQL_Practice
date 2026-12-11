CREATE or alter TRIGGER deleteGenres 
on Genres 
instead of DELETE
as BEGIN
    update Books
    set GenreID = NULL
    WHERE GenreID in (
        select GenreID
        from deleted
    )

    DELETE from Genres
    WHERE GenreID in (
        select GenreID 
        from deleted
    )
END
delete from Genres where GenreID in (1,2)
SELECT * from Books
SELECT * from Genres