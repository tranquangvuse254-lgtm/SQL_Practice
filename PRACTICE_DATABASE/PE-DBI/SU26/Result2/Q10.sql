UPDATE b
SET b.TotalAmount = ISNULL(SUM(bd.SubTotal), 0)
                 + isnull(sum(bs.TotalCost), 0)
FROM Booking b
 JOIN BookingDetail bd 
    on b.BookingID = bd.BookingID
 JOIN BookingService bs
    on bs.BookingID = b.BookingID
WHERE b.BookingID BETWEEN 10 and 20
