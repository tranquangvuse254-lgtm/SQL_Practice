SELECT TOP 10 c.City, 
COUNT(*) AS NumOfOrder, 
SUM(od.Quantity) AS Total
FROM Customer c
JOIN Orders o ON o.CustomerID = c.ID
JOIN OrderDetails od ON od.OrderID = o.ID
GROUP BY c.City
ORDER BY NumOfOrder DESC