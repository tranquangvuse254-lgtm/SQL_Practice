CREATE PROCEDURE addService 
    @bookingID INT,
    @serviceID INT,
    @quantity INT
AS
BEGIN
    IF not EXISTS(
        SELECT 1 from Booking b
        WHERE b.BookingID = @bookingID
    )
    or not EXISTS(
        SELECT 1 from Service s
        WHERE s.ServiceID = @serviceID
    )
    OR @quantity < 0

    BEGIN
    PRINT 'Input values are not valid.'
    RETURN 1;
    end;

    INSERT into BookingService (BookingID, ServiceID, Quantity, TotalCost)
    SELECT @bookingID,
    @serviceID,
    @quantity,
    @quantity * s.UnitPrice
    FROM Service s
    WHERE s.ServiceID = @serviceID
end;

SELECT * from BookingService

declare @status int
exec @status = addService 100, 10, 2
select @status as Status

