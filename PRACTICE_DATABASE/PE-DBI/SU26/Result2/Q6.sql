SELECT s.Category,
       COUNT(*)                         AS NumberOfServices,
       MIN(ISNULL(c.cnt, 0))            AS MinBookingsPerService,
       MAX(ISNULL(c.cnt, 0))            AS MaxBookingsPerServices
FROM Service s
LEFT JOIN (
    SELECT ServiceID, COUNT(DISTINCT BookingID) AS cnt
    FROM BookingService
    WHERE YEAR(ServiceDate) = 2024
    GROUP BY ServiceID
) c ON c.ServiceID = s.ServiceID
GROUP BY s.Category
-- ORDER BY s.Category;


SELECT s.Category,
count(*),
MIN(ISNULL(x.cnt,0)) min,
MAX(ISNULL(x.cnt, 0 ))
from Service s left join 
(select bv.ServiceID, count(distinct bv.BookingID) cnt
from BookingService bv 
where YEAR(bv.ServiceDate) = 2024
GROUP BY bv.ServiceID) x on x.ServiceID = s.ServiceID
GROUP BY s.Category