select t.ID,
t.Title,
a.Title,
a.ReleaseYear,
ar.Name,
ar.Gender,
ar.Country
from Tracks t 
join Albums a on a.ID =t.AlbumID
join Artists ar on ar.ID = a.ArtistID and ar.Gender = 'Female'
where a.ReleaseYear = 2020 and ar.Country = 'USA'