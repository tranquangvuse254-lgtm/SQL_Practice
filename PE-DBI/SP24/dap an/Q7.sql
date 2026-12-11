Select b1.id as booking_platform_id ,b1.name as booking_platform_name, 
Case when t1.NumberOfMalePassengers is Null then 0 else t1.NumberOfMalePassengers End NumberOfMalePassengers,
Case when t1.NumberOfFemalePassengers is Null then 0 else t1.NumberOfFemalePassengers End NumberOfFemalePassengers
from bookingPlatform b1 left join 
(SELECT
    bp.id AS booking_platform_id,
    bp.name AS booking_platform_name,
    COALESCE(SUM(CASE WHEN p.gender = 'Male' THEN 1 ELSE 0 END), 0) AS NumberOfMalePassengers,
    COALESCE(SUM(CASE WHEN p.gender = 'Female' THEN 1 ELSE 0 END), 0) AS NumberOfFemalePassengers
FROM
    bookingPlatform bp
    left JOIN booking b ON bp.id = b.booking_platform_id
    LEFT JOIN passenger p ON b.passenger_id = p.id
    LEFT JOIN flight f ON b.flight_id = f.id
    LEFT JOIN airport a_dep ON f.departing_airport = a_dep.id
    LEFT JOIN airport a_arr ON f.arriving_airport = a_arr.id
WHERE
    a_dep.country = 'Germany' AND a_arr.country != 'Germany'
GROUP BY
    bp.id, bp.name) as t1 
on b1.id = t1.booking_platform_id
