create or ALTER PROC CountProduct
@OrderID NVARCHAR(255),
@NbProducts int OUTPUT
AS
BEGIN
    set @NbProducts = (
        select count(o.OrderID)
        from OrderDetails o 
        WHERE o.OrderID = @OrderID
    )
END
declare @t int
exec CountProduct 'CA-2014-100391', @t output 
print @t

SELECT * from OrderDetails
SELECT * from Orders
