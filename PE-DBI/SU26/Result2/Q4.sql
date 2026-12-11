SELECT rt.RoomTypeID, rt.TypeName, rt.Description,
       r.RoomNumber, r.Floor,
       x.DetailID, x.BookingGuestID, x.FirstName, x.LastName, x.Nationality
FROM RoomType rt
LEFT JOIN Room r ON r.RoomTypeID = rt.RoomTypeID
LEFT JOIN (
    SELECT bd.DetailID, bd.RoomID, bg.BookingGuestID,
           g.FirstName, g.LastName, g.Nationality
    FROM BookingDetail bd
    JOIN BookingGuest bg ON bg.DetailID = bd.DetailID
    JOIN Guest g         ON g.GuestID   = bg.GuestID
                        AND g.Nationality = 'Japanese'
) x ON x.RoomID = r.RoomID
WHERE rt.TypeName IN ('Standard', 'Suite')
ORDER BY rt.TypeName DESC, x.DetailID DESC, x.BookingGuestID ASC;