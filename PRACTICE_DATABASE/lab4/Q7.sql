SELECT  c.CategoryID,
        c.CategoryName,
        p.ProductID,
        p.ProductName,
        SUM(od.Quantity * od.UnitPrice) AS Revenue
FROM    Orders o
        JOIN [Order Details] od ON od.OrderID    = o.OrderID
        JOIN Products p         ON p.ProductID   = od.ProductID
        JOIN Categories c       ON c.CategoryID  = p.CategoryID
WHERE   o.OrderDate BETWEEN '1996-07-01' AND '1996-07-05'
GROUP BY c.CategoryID, c.CategoryName, p.ProductID, p.ProductName
ORDER BY c.CategoryID, p.ProductID