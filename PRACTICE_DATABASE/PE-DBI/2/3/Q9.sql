create TRIGGER tr_insert_Product_Subcategory
on Product
after INSERT 
AS
BEGIN
SELECT i.ProductID,
i.name ProductName,
i.SubcategoryID,
ps.Name SubcategoryName,
ps.Category
 from inserted i 
 JOIN ProductSubcategory ps on ps.SubcategoryID = i.SubcategoryID
END

insert into Product(ProductID, Name, Cost, Price, SubcategoryID, SellStartDate)
values (1005, 'Product Test', 12, 15, 1, '2021-10-25'),
(1006, 'Product Test', 12, 15, 1, '2021-10-25')

DELETE from Product 
WHERE ProductID = 1005