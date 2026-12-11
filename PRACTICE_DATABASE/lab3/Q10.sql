SELECT p.ID, p.ProductName, COUNT(od.OrderID) AS NumberOfOrders
FROM Product p
left JOIN OrderDetails od ON od.ProductID = p.ID
GROUP BY p.ID, 
p.ProductName
HAVING COUNT(od.OrderID) = (
    SELECT MIN(x.Total)
    FROM (SELECT COUNT(od2.OrderID) AS Total
        FROM Product p2
        left JOIN OrderDetails od2 ON od2.ProductID = p2.ID
        GROUP BY p2.ID) x
)
ORDER BY p.ID