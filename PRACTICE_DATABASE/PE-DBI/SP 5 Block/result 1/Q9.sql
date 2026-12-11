CREATE or ALTER TRIGGER TrInsertReservation 
on Reservations
instead of INSERT

as
if not exists (
    SELECT 1
    from inserted i
    JOIN RestaurantTables RT 
        on rt.TableID = i.TableID
    WHERE i.NumberOfPeople > rt.Capacity
)
 BEGIN
    INSERT INTO Reservations (ReservationID, CustomerID, 
    TableID, ReservationTime, NumberOfPeople, Status)
    SELECT i.ReservationID,
    i.CustomerID,
    i.TableID,
    i.ReservationTime,
    i.NumberOfPeople,
    i.[Status]
     from inserted i
END

INSERT INTO Reservations (ReservationID, CustomerID, TableID, ReservationTime,
NumberOfPeople, Status)
values (225,23,5,'2025-05-30 18:00:00.000', 5, 'Confirmed'),
(226,24,7,'2025-05-30 18:00:00.000', 4, 'Confirmed')

INSERT INTO Reservations (ReservationID, CustomerID, TableID, ReservationTime,
NumberOfPeople, Status)
values (227,23,5,'2025-05-30 18:00:00.000', 3, 'Confirmed'),
(228,24,7,'2025-05-30 18:00:00.000', 4, 'Confirmed')

DELETE from Reservations

SELECT * from Reservations

