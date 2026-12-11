SELECT p.ProductID,
p.Name,
 p.Color,
 p.Cost,
 p.Price,
 l.LocationID,
 l.Name,
 pi.Shelf,
 pi.Bin,
 pi.Quantity
from Product p 
LEFT JOIN ProductInventory pi on p.ProductID = pi.ProductID
LEFT JOIN [Location] l on l.LocationID = pi.LocationID
WHERE p.Color = 'Yellow'
and p.Cost < 400

SELECT pm.ModelID,
pm.Name,
isnull(x.cnt, 0)
from ProductModel pm 
left JOIN (
SELECT p.ModelID,
count(distinct p.ProductID) cnt
from Product p 
GROUP BY p.ModelID
) x on x.ModelID = pm.ModelID
WHERE pm.Name LIKE 'Mountain%' 
or pm.Name like 'ML Mountain%'
ORDER BY x.cnt desc,
pm.Name

WITH x as (
    SELECT p.ProductID,
    p.Name,
    SUM(pi.Quantity) TotalQuantity
    from Product p 
    join ProductInventory pi 
    on p.ProductID = pi.ProductID
    group by p.ProductID,
    p.Name
),
y as (
    SELECT *,
    RANK() OVER(
        order by x.TotalQuantity desc
    ) r
    from x 
)
SELECT y.ProductID,
y.Name,
y.TotalQuantity
from y 
WHERE y.r = 1

with x as (
SELECT 
l.LocationID,
l.Name LocationName,
 p.ProductID,
 p.Name ProductName,
 pi.Quantity
FROM [Location] l
LEFT JOIN ProductInventory pi on pi.LocationID = l.LocationID
LEFT JOIN Product p on p.ProductID = pi.ProductID
),
y as (
    SELECT *,
    RANK() OVER (
        partition by x.LocationID
        ORDER BY x.Quantity DESC
    ) r
    FROM x 
)
SELECT y.LocationID,
y.LocationName,
y.ProductID,
y.ProductName,
y.Quantity
from y 
WHERE y.r = 1
ORDER BY y.LocationName
