select g.Nationality, g.GuestID,
CONCAT(g.FirstName, ' ', g.LastName) GuestName,
MIN(ISNULL(s.[sum], 0)) totalRevenue
 from Guest g left join
(select b.BookingID, sum (bd.SubTotal + bs.TotalCost) sum, b.GuestID
from Booking b 
left join BookingDetail bd on b.BookingID = bd.BookingID
left join BookingService bs on bs.BookingID = b.BookingID and year(b.BookingDate) = '2025'
GROUP BY b.BookingID, b.GuestID) s on g.GuestID = s.GuestID
GROUP BY g.Nationality, g.GuestID, g.FirstName, g.LastName
ORDER BY g.Nationality 


select SUM(bd.SubTotal) 
from Booking b
 join BookingDetail bd on b.BookingID = bd.BookingID
 


WITH Rev AS (
    SELECT g.GuestID,
           g.Nationality,
           g.FirstName + ' ' + g.LastName AS GuestName,
           ISNULL((SELECT SUM(bd.SubTotal)
                   FROM Booking b JOIN BookingDetail bd ON bd.BookingID = b.BookingID
                   WHERE b.GuestID = g.GuestID AND YEAR(b.CheckInDate) = 2025), 0)
         + ISNULL((SELECT SUM(bs.TotalCost)
                   FROM Booking b JOIN BookingService bs ON bs.BookingID = b.BookingID
                   WHERE b.GuestID = g.GuestID AND YEAR(b.CheckInDate) = 2025), 0)
           AS TotalRevenue
    FROM Guest g
),
Ranked AS (
    SELECT *, MIN(TotalRevenue) OVER (PARTITION BY Nationality) AS MinRev
    FROM Rev
)
SELECT Nationality, GuestID, GuestName, CAST(TotalRevenue AS DECIMAL(10,2)) AS TotalRevenue
FROM Ranked
WHERE TotalRevenue = MinRev
ORDER BY Nationality ASC, GuestName ASC;





