WITH ItemSales AS (
    SELECT
        mi.ItemID,
        mi.ItemName,
        mi.Category,
        ISNULL(SUM(
            CASE
                WHEN o.OrderID IS NOT NULL
                THEN od.Price * od.Quantity
                ELSE 0
            END
        ), 0) AS TotalAmount
    FROM MenuItems mi
    LEFT JOIN OrderDetails od
        ON mi.ItemID = od.ItemID
    LEFT JOIN Orders o
        ON o.OrderID = od.OrderID
        AND o.OrderTime >= '20230101'
        AND o.OrderTime < '20240101'
        AND o.Status = 'Completed'
    GROUP BY
        mi.ItemID,
        mi.ItemName,
        mi.Category
)
SELECT *
FROM ItemSales
WHERE TotalAmount < (
    SELECT AVG(TotalAmount)
    FROM ItemSales
)
ORDER BY TotalAmount ASC, ItemID ASC