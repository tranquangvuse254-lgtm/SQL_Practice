select b.BookingID, CONCAT(g.FirstName, ' ', g.LastName) GuestName, g.Nationality,
 FORMAT(b.CheckInDate, 'yyyy-MM-dd') checkin , bs.BookingServiceID, s.ServiceName, s.Category
from Booking b JOIN Guest g on g.GuestID = b.GuestID
join BookingService bs on bs.BookingID = b.BookingID
join Service s on s.ServiceID = bs.ServiceID 
WHERE YEAR(b.CheckInDate) = 2025 and s.Category = 'Food & Beverage'
