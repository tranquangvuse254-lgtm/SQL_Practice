WITH ProductTotal AS (
    SELECT  p.ProductID,
            p.ProductName,
            SUM(od.Quantity) AS Total
    FROM    Products p
            JOIN [Order Details] od ON od.ProductID = p.ProductID
    GROUP BY p.ProductID, p.ProductName
),
Ranked AS (
    SELECT  *,
            RANK() OVER (ORDER BY Total DESC) AS HighLevel,
            RANK() OVER (ORDER BY Total ASC)  AS LowLevel
    FROM    ProductTotal
)
SELECT  ProductID, ProductName, Total
FROM    Ranked
WHERE   HighLevel <= 3 OR LowLevel <= 3
ORDER BY Total DESC