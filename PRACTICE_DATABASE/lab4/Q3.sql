SELECT  c.CategoryID,
        c.CategoryName,
        p.ProductName,
        p.UnitPrice
FROM    Products p
        JOIN Categories c ON c.CategoryID = p.CategoryID
WHERE   p.UnitPrice >= 50
ORDER BY p.UnitPrice DESC, c.CategoryID ASC