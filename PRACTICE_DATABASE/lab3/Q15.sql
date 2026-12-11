SELECT c.City, COUNT(*) AS total
FROM Customer c
JOIN Orders o ON o.CustomerID = c.ID
WHERE o.OrderDate + 7 <= o.ShipDate
GROUP BY c.City
ORDER BY total DESC, c.City