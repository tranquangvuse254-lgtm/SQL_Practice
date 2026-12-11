SELECT bp.id, bp.name, count(x.id) m
from bookingPlatform bp
left join 
(
SELECT b.booking_platform_id, b.id
from booking b join passenger p on p.id = b.passenger_id
where YEAR(b.booking_time) = 2023 
and MONTH(b.booking_time) = 04
and p.gender = 'Female') x 
on x.booking_platform_id = bp.id
GROUP BY  bp.id, bp.name
ORDER BY m desc, bp.name