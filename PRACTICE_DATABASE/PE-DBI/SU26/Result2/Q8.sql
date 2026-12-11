

create PROCEDURE addService
    @bookingID int,
    @serviceID INT,
    @quantity INT
as
BEGIN
if not EXISTS(
    SELECT 1 from Booking
    WHERE BookingID = @bookingID
)
OR not EXISTS(
    SELECT 1 FROM BookingService 
    WHERE BookingServiceID = @serviceID
)
OR @quantity < 0 

    BEGIN 
    PRINT 'Input values are not valid.'
    RETURN 1
    end;

INSERT into BookingService 
    (BookingID, ServiceID,Quantity,TotalCost)
    SELECT 
    @bookingID,
    @serviceID,
    @quantity,
    @quantity * s.UnitPrice
     FROM Service s 
     WHERE s.ServiceID = @serviceID

     RETURN 0;

end;



--testkey
SELECT *
from sys.procedures
WHERE name = 'addService'



DECLARE @result INT;

EXEC @result = addService
    @bookingID = 99,
    @serviceID = 15,
    @quantity = 2;

SELECT @result AS ReturnValue;

SELECT *
FROM BookingService
WHERE BookingID = 99
  AND ServiceID = 15;

  select * from BookingService

  declare @status int
exec @status = addService 1000, 5, 2
select @status as Status

declare @status int
exec @status = addService 99, 15, 2
select @status as Status


declare @status int
exec @status = addService 99, 5, -2
select @status as Status


