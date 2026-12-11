DECLARE @airline_id INT
SELECT @airline_id = id FROM airline WHERE name = 'Vietnam Airlines';

DECLARE @departing_airport_id INT, @arriving_airport_id INT
SELECT @departing_airport_id = id FROM airport WHERE code = 'HAN';
SELECT @arriving_airport_id = id FROM airport WHERE code = 'CDG';

INSERT INTO flight (id, airline_id, departing_airport, arriving_airport, departing_gate, arriving_gate, departure_time, arrival_time)
VALUES (400, @airline_id, @departing_airport_id, @arriving_airport_id, NULL, NULL, '2024-03-17 23:15:00', '2024-03-18 06:30:00');