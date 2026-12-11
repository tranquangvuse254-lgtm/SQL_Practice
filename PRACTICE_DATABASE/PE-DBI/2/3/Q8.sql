CREATE or ALTER proc proc_product_quantity 
@productID int,
@totalQuantity int output
AS
BEGIN
    set @totalQuantity = (
        select sum(pi.Quantity)
        from Product p 
        JOIN ProductInventory pi
            on pi.ProductID = p.ProductID
            WHERE p.ProductID = @productID
    )
END

declare @x int
exec proc_product_quantity 1, @x output 
select @x as TotalQuantity