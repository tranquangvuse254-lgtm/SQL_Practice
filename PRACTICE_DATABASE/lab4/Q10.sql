SELECT  YEAR(OrderDate) AS [Year],
        COUNT(*) AS TotalOrder
FROM Orders
GROUP BY YEAR(OrderDate)
ORDER BY [Year]