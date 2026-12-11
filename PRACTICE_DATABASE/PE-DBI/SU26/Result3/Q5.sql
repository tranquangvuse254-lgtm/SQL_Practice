SELECT s.ServiceID, s.ServiceName, s.Category,
COUNT(distinct x.BookingID) total ,
sum(ISNULL(x.TotalCost, 0)) ve,
isnull(sum(x.TotalCost) / sum(nullif(x.Quantity ,0)) , 0) avg


from Service s 
LEFT JOIN
(SELECT b.BookingID, bs.Quantity, bs.TotalCost, bs.ServiceID
from Booking b 
join BookingService bs on bs.BookingID = b.BookingID 
and YEAR(b.CheckInDate) = 2024) x on x.ServiceID = s.ServiceID
GROUP BY s.ServiceID, s.ServiceName, s.Category