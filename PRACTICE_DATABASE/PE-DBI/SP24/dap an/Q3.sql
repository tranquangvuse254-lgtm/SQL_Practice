SELECT 
flight.id AS flight_id, 
       departing_airport, 
       arriving_airport, 
       flight.departure_time, 
       flight.arrival_time, 
       airline.name AS airlineName
FROM flight
JOIN airport AS departing_airport ON flight.departing_airport = departing_airport.id
JOIN airport AS arriving_airport ON flight.arriving_airport = arriving_airport.id
JOIN airline ON flight.airline_id = airline.id
WHERE airline.name = 'Vietnam Airlines';

