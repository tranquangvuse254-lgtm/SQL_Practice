SELECT  p.ProductID,
        p.ProductName,
        SUM(od.Quantity) AS Total
FROM    Products p
        JOIN [Order Details] od ON od.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
HAVING  SUM(od.Quantity) = (SELECT MAX(t.Total)
                            FROM (SELECT SUM(Quantity) AS Total
                                  FROM [Order Details]
                                  GROUP BY ProductID) t)
ORDER BY p.ProductID