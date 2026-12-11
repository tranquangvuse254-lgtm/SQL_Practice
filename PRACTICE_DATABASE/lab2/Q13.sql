SELECT TOP 10 p.ProductName, SUM(od.Quantity) AS Total
FROM Customer c
JOIN Orders o ON o.CustomerID = c.ID
JOIN OrderDetails od ON od.OrderID = o.ID
JOIN Product p ON p.ID = od.ProductID
WHERE c.City = 'New York City'
GROUP BY p.ID, p.ProductName
ORDER BY Total DESC, p.ProductName