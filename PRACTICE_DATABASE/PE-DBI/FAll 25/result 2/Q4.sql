


SELECT 
    m.Category, 
    m.ItemID, 
    m.ItemName, 
    sub.CustomerID, 
    sub.FullName
FROM MenuItems m
LEFT JOIN (
    SELECT 
        od.ItemID, 
        c.CustomerID, 
        c.FullName
    FROM OrderDetails od
    JOIN Orders o ON od.OrderID = o.OrderID
    JOIN Customers c ON o.CustomerID = c.CustomerID
    WHERE YEAR(o.OrderTime) = 2025 AND MONTH(o.OrderTime) = 08
) sub ON m.ItemID = sub.ItemID
WHERE m.Category = N'Món chính'
GROUP BY m.Category, m.ItemID, m.ItemName, sub.CustomerID, sub.FullName
ORDER BY m.ItemName ASC, sub.CustomerID ASC;