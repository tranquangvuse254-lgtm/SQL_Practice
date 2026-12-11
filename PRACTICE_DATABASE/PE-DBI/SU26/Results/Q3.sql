SELECT b.BookingID, CONCAT(G.FirstName, ' ', G.LastName) GuestName, g.Nationality, b.BookingDate, bd.DetailID, r.RoomNumber
FROM Guest G JOIN Booking b on G.GuestID = b.GuestID 
JOIN BookingDetail bd on bd.BookingID = b.BookingID
JOIN room r on r.RoomID = bd.RoomID
WHERE g.Nationality in ('Chinese','Japanese') and YEAR(b.BookingDate) = 2024
