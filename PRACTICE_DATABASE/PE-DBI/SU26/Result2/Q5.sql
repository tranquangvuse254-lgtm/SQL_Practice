

SELECT rt.RoomTypeID,
       rt.TypeName,
       COUNT(DISTINCT x.BookingID)                      AS TotalBookings,
       CAST(ISNULL(SUM(x.SubTotal), 0) AS DECIMAL(10,2)) AS TotalRevenue,
       CAST(ISNULL(SUM(x.SubTotal) * 1.0 / NULLIF(SUM(x.NumNights), 0), 0)
            AS DECIMAL(10,2))                           AS AveragePricePerNight
FROM RoomType rt
LEFT JOIN Room r ON r.RoomTypeID = rt.RoomTypeID
LEFT JOIN (
    SELECT bd.RoomID, bd.BookingID, bd.SubTotal, bd.NumNights
    FROM BookingDetail bd
    JOIN Booking b ON b.BookingID = bd.BookingID
    and YEAR(b.CheckInDate ) = '2024' AND MONTH(b.CheckInDate ) = '01'
) x ON x.RoomID = r.RoomID
GROUP BY rt.RoomTypeID, rt.TypeName
ORDER BY TotalRevenue DESC, rt.TypeName ASC;