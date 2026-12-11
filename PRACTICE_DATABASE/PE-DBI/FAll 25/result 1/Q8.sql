CREATE or ALTER PROCEDURE MonthlySalesSummary
@year INT
AS
BEGIN
with getMonth as (
    SELECT 1 as MonthNumber
    UNION ALL
    SELECT MonthNumber + 1
     from getMonth
     WHERE MonthNumber < 12
)
    SELECT
        CONCAT(DATENAME(MONTH, DATEFROMPARTS(@year, m.MonthNumber, 1)),'/', @year) AS [Month],
        COUNT(distinct o.OrderID) as NumberOfOrders,
        COALESCE(sum(od.Quantity * od.Price), 0) as TotalRevenue 
    from getMonth m 
    left JOIN Orders o on  MONTH(o.OrderTime) = m.MonthNumber
    and o.[Status] = 'Completed' and YEAR(o.OrderTime) = @year
    LEFT JOIN OrderDetails od on o.OrderID = od.OrderID
    
    GROUP BY m.MonthNumber
    ORDER BY m.MonthNumber
END

execute MonthlySalesSummary 2023