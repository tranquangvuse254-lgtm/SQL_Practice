select b.id, f.id, f.departure_time, p.first_name, p.last_name, p.gender, bp.name
 from booking b
JOIN flight f on f.id = b.flight_id 
join passenger p on p.id = b.passenger_id 
and p.gender = 'Male'
join bookingPlatform bp on bp.id = b.booking_platform_id and bp.name = 'Expedia'