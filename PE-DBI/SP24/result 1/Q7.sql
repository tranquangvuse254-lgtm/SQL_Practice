select bb.id, bb.name, 
ISNULL(x.NumberOfMalePassengers, 0) AS NumberOfMalePassengers,
ISNULL(x.NumberOfFemalePassengers, 0) AS NumberOfFemalePassengers
-- co the dungf case   -- Case when t1.NumberOfMalePassengers is Null then 0 else t1.NumberOfMalePassengers End NumberOfMalePassengers,
from bookingPlatform bb
LEFT JOIN
(select bp.id as booking_platform_id,
 bp.name as booking_platfrom_name,
coalesce (SUM(case when p.gender = 'Male' then 1 else 0 end), 0) as NumberOfMalePassengers,
coalesce (SUM(case when p.gender = 'Female' then 1 else 0 end), 0) as NumberOfFemalePassengers
 from bookingPlatform bp
left join booking b on b.booking_platform_id = bp.id
left join passenger p on p.id = b.passenger_id
left join flight f on f.id = b.flight_id
left join airport a on f.departing_airport = a.id
left join airport aa on f.arriving_airport = aa.id
where a.country = 'Germany' and aa.country  != 'Germany'
group by bp.id, bp.name) x on x.booking_platform_id = bb.id

GROUP BY bb. id, bb.name, x.NumberOfMalePassengers, x.NumberOfFemalePassengers
