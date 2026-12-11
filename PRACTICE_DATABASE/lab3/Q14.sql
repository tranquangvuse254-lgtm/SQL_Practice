SELECT TOP 10
    T.City,
    T.TotalAmount
FROM (
    SELECT
        c.City,
        SUM(od.Quantity * od.SalePrice * (1 - od.Discount)) AS TotalAmount
    FROM Customer c
    JOIN Orders o ON o.CustomerID = c.ID
    JOIN OrderDetails od ON od.OrderID = o.ID
    GROUP BY c.City
) AS T
ORDER BY T.TotalAmount DESC
