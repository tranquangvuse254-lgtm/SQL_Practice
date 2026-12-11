CREATE or ALTER PROCEDURE AddReservation
@ReservationID INT,
@CustomerID INT,
@TableID INT,
@ReservationTime DATETIME,
@NumberOfPeople INT
AS
BEGIN 
    if not exists (
        SELECT 1 
        FROM Reservations r
        WHERE r.ReservationTime = @ReservationTime
        and r.TableID = @TableID
        and r.[Status] = 'Confirmed'
    )
BEGIN
    INSERT into Reservations(ReservationID, CustomerID, TableID, ReservationTime, NumberOfPeople , [Status])
    VALUES(@ReservationID, @CustomerID, @TableID, @ReservationTime, @NumberOfPeople, 'Comfirmed')
END
END

execute AddReservation @ReservationID = 220, @CustomerID = 23, @TableID = 26,
@ReservationTime = '2023-11-27 17:45:00.000', @NumberOfPeople = 4


execute AddReservation @ReservationID = 221, @CustomerID = 24, @TableID = 26,
@ReservationTime = '2023-11-27 17:55:00.000', @NumberOfPeople = 4

select * from Reservations