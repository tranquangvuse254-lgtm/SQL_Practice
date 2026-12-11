CREATE or ALTER TRIGGER tr_insertPlaylist 
on Playlists
INSTEAD of INSERT
AS
BEGIN
INSERT Playlists (Title, UserID,CreatedAt)
SELECT 
i.Title,
i.UserID,
case 
    when i.CreatedAt >= u.RegistrationDate
    and i.CreatedAt <= GETDATE()
    then i.CreatedAt
    else GETDATE()
end
FROM inserted i
join Users u 
    on i.UserID = u.ID

END

INSERT Playlists (Title, UserID, CreatedAt)
VALUES 
('Playlist Test 1', 10,'2025-10-12'),
('Playlist Test 2',50,'2025-11-12'),
('Playlist Test 3',12, '2020-05-12'),
('Playlist Test 4', 13,'2031-02-15')

SELECT * from Playlists