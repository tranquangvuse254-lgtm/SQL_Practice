SELECT booking.id AS booking_id, 
       booking.flight_id, 
       flight.departure_time, 
       passenger.id AS passenger_id, 
       passenger.first_name, 
       passenger.last_name, 
       passenger.gender, 
       bookingPlatform.name AS bookingPlatformName
FROM booking
JOIN passenger ON booking.passenger_id = passenger.id
JOIN flight ON booking.flight_id = flight.id
JOIN bookingPlatform ON booking.booking_platform_id = bookingPlatform.id
WHERE passenger.gender = 'Male' 
AND bookingPlatform.name = 'Expedia';
