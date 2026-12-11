select b1.id as BookingPlatformId,b1.name as BookingPlatformName, Case when NumberOfBookings is Null then 0 else NumberOfBookings end as NumberOfBookings
from bookingPlatform b1
left join 
(SELECT 
    bookingPlatform.id AS BookingPlatformId,
    bookingPlatform.name AS BookingPlatformName,
    COUNT(booking.id) AS NumberOfBookings
FROM 
    bookingPlatform
LEFT JOIN booking ON booking.booking_platform_id = bookingPlatform.id
LEFT JOIN passenger ON booking.passenger_id = passenger.id
WHERE 
    passenger.gender = 'Female'
    AND YEAR(booking.booking_time) = 2023
    AND MONTH(booking.booking_time) = 4
GROUP BY 
    bookingPlatform.id, bookingPlatform.name) as t1
on b1.id= t1.BookingPlatformId
ORDER BY 
    NumberOfBookings DESC, BookingPlatformId ASC;
