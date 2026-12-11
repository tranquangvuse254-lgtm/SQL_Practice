CREATE TRIGGER updateRetals
on Rentals
after UPDATE
AS
BEGIN
    Update Rentals
    SET TotalAmount =
     cc.RentalPricePerDay * (DATEDIFF(day, r.RentalDate, r.ReturnDate)) + 1
    from CarCategories cc
    join Cars c on c.CategoryID = cc.CategoryID
    JOIN Rentals r on r.CarID = c.CarID
    join inserted i on i.RentalID = r.RentalID
    WHERE i.RentalDate is NOT NULL
    and i.ReturnDate is NOT NULL
END

update Rentals
set ReturnDate = dateadd(day,1, ReturnDate)
where RentalID in (1,2)

SELECT * from Rentals