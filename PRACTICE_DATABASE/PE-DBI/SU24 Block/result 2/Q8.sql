create or ALTER proc P2 
@year int,
@CategoryName VARCHAR(50),
@NumberOfRentals int OUTPUT,
@TotalAmount decimal(10,2) OUTPUT
AS
BEGIN
SET @NumberOfRentals = (
    select COUNT(r.RentalID) cnt
    from Rentals r
    JOIN Cars c on r.CarID = c.CarID
    JOIN CarCategories cc on cc.CategoryID = c.CategoryID
    WHERE YEAR(r.RentalDate) = @year 
    and cc.CategoryName = @CategoryName
)

SET @TotalAmount = (
    select SUM(r.TotalAmount) cnt
    from Rentals r
    JOIN Cars c on r.CarID = c.CarID
    JOIN CarCategories cc on cc.CategoryID = c.CategoryID
    WHERE YEAR(r.RentalDate) = @year 
    and cc.CategoryName = @CategoryName
)

end

declare @x int, @y decimal(10,2)
execute P2 @year=2019, @categoryName = 'Compact', @NumberOfRentals = @x output,
@totalAmount = @y output
select @x as NumberOfRentals, @y as TotalAmount
