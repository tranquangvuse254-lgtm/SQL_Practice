SELECT r.RoomTypeID, rt.TypeName, COUNT( b.BookingID) AS TotalBookings /* lọc bỏ các dòng bị trùng lặp (duplicate)*/ , 
SUM(b.TotalAmount) /* nếu khác null trả về gtri bth, = null trả về 0 */ ,
Avg (bd.PricePerNight)
from BookingDetail bd join Room r on r.RoomID = bd.RoomID
 JOIN RoomType rt on rt.RoomTypeID = r.RoomTypeID
JOIN Booking b on b.BookingID = bd.BookingID and YEAR(b.BookingDate) = '2024' and MONTH(b.BookingDate) = '01'
GROUP BY r.RoomTypeID, rt.TypeName

SELECT * from Booking b ORDER BY b.BookingDate

select b.TotalCost
From BookingService B
SELECT
    rt.RoomTypeID,
    rt.TypeName,

    COUNT(DISTINCT b.BookingID) AS TotalBookings,

    COALESCE(sum(), 0) AS TotalRevenue,

    CAST(
        COALESCE(SUM(b.TotalAmount), 0) /
        NULLIF(SUM(bd.NumNights), 0)
        AS DECIMAL(10,2)
    ) AS AveragePricePerNight

FROM RoomType rt

LEFT JOIN Room r
    ON r.RoomTypeID = rt.RoomTypeID

LEFT JOIN BookingDetail bd
    ON bd.RoomID = r.RoomID

LEFT JOIN Booking b
    ON b.BookingID = bd.BookingID
    AND YEAR(b.CheckInDate) = '2024'
    AND  MONTH(b.CheckInDate) = '01'

GROUP BY
    rt.RoomTypeID,
    rt.TypeName

ORDER BY
    TotalRevenue DESC,
    rt.TypeName ASC;