WITH ItemSales AS (
    SELECT
        m.ItemID,
        m.ItemName,
        m.Category,
        ISNULL(s.TotalAmount, 0) AS TotalAmount
    FROM MenuItems m
     left JOIN (
        SELECT
            od.ItemID,
            SUM(od.Quantity * od.Price) AS TotalAmount
        FROM OrderDetails od
         right JOIN Orders o
            ON o.OrderID = od.OrderID
        and o.Status = 'Completed'
          AND YEAR(o.OrderTime) = 2023
        GROUP BY od.ItemID
    ) s
        ON s.ItemID = m.ItemID
)
SELECT
    ItemID,
    ItemName,
    Category,
    TotalAmount
FROM ItemSales
WHERE TotalAmount  <
(SELECT AVG(TotalAmount)
    FROM ItemSales)
ORDER BY TotalAmount ASC, ItemID ASC;