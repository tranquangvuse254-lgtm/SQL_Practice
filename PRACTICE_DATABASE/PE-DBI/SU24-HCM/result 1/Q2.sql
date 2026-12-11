SELECT * 
from ProductSubcategory p
WHERE p.Category = 'Accessories'

SELECT p.ProductID,
p.LocationID,
p.Quantity
from ProductInventory p

SELECT p.ProductID,
p.Name,
p.Color,
p.Price,
pi.LocationID,
l.Name,
pi.Shelf,
pi.Bin,
pi.Quantity
FROM Product p 
LEFT JOIN ProductInventory pi 
    on pi.ProductID = p.ProductID
LEFT JOIN [Location] L
    on l.LocationID = pi.LocationID
WHERE p.Color = 'Yellow'
and p.Cost < 400
