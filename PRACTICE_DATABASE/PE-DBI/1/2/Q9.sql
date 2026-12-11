CREATE or ALTER trigger InsertProduct 
on Product
instead of INSERT
AS
BEGIN
    INSERT into Product(ProductName, UnitPrice, SubCategoryID)
    SELECT i.ProductName,
    i.UnitPrice,
    i.SubCategoryID
    from inserted i
    JOIN SubCategory sc on sc.ID = i.SubCategoryID
    
    SELECT i.ProductName,
    sc.SubCategoryName from inserted i
    join SubCategory sc on sc.ID = i.SubCategoryID
END
insert into Product(ProductName, UnitPrice, SubCategoryID)
values ('Craft paper', 0.5, 3)

DELETE from Product
WHERE ProductName = 'Craft paper'


SELECT * from Product
WHERE ProductName = 'Craft paper'
