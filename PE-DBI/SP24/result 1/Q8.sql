CREATE or ALTER PROCEDURE P1 
@passenger_id int,
@numberOfBookings int OUTPUT
AS
BEGIN
set @numberOfBookings = (
    select count(*)
     FROM booking b
     WHERE b.passenger_id = @passenger_id
)
END
declare @x int
exec P1 1, @x output
select @x as NumberOfBookings

SELECT * FROM booking
