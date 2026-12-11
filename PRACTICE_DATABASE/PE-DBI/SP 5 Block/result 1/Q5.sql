SELECT 
m.MenuItemID,
m.Name,
m.Category,
sum(distinct od.Quantity) TotalQuantity,
SUM(od.Quantity * od.Price) TotalAmount,
COUNT(distinct o.CustomerID) NumberOfCustomers
from MenuItems m 
left JOIN OrderDetails od on od.MenuItemID = m.MenuItemID
LEFT JOIN Orders o on o.OrderID = od.OrderID
AND o.OrderDate >= '20241001'
AND o.OrderDate < '20241101'
WHERE m.Category = 'Main Course'
GROUP BY
m.MenuItemID,
m.Name,
m.Category

SELECT
    m.MenuItemID,
    m.Name,
    m.Category,
    COALESCE(SUM(x.Quantity), 0) AS TotalQuantity,
    COALESCE(SUM(x.Quantity * x.Price), 0) AS TotalAmount,
    COUNT(DISTINCT x.CustomerID) AS NumberOfCustomers
FROM MenuItems m
LEFT JOIN (
    SELECT
        od.MenuItemID,
        od.Quantity,
        od.Price,
        o.CustomerID
    FROM OrderDetails od
    JOIN Orders o
        ON od.OrderID = o.OrderID
    WHERE o.OrderDate >= '20241001'
      AND o.OrderDate < '20241101'
) x
    ON m.MenuItemID = x.MenuItemID
WHERE m.Category = 'Main Course'
GROUP BY
    m.MenuItemID,
    m.Name,
    m.Category;