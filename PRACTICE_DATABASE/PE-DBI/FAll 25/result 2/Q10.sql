SELECT * from Reservations
SELECT * from Customers
SELECT * from ReservationTables
SELECT * from Tables

INSERT INTO Reservations (CustomerID, ReservationID, GuestCount, ReservationTime )
values( 7,
210,
5,
'2025-11-20 19:15:00:000'
)

INSERT into ReservationTables (ReservationID, TableID)
SELECT 
210,
MIN(TableID) 
FROM Tables 
WHERE Capacity >= 5

SELECT * from Tables
WHERE Capacity >=5