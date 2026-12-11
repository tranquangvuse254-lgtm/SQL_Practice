SELECT airline.id AS airline_id,
       airline.name AS airlineName,
       COUNT(flight.id) AS NumberOfFlights
FROM airline
JOIN flight ON airline.id = flight.airline_id
WHERE airline.name NOT IN ('Vietnam Airlines', 'Air France', 'Lufthansa Airlines')
GROUP BY airline.id, airline.name
HAVING COUNT(flight.id) > (
    SELECT MAX(NumberOfFlights)
    FROM (
        SELECT COUNT(flight.id) AS NumberOfFlights
        FROM airline
        JOIN flight ON airline.id = flight.airline_id
        WHERE airline.name IN ('Vietnam Airlines', 'Air France', 'Lufthansa Airlines')
        GROUP BY airline.id
    ) AS MaxFlights
)
ORDER BY airline_id ASC;
