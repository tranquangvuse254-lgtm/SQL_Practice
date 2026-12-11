SELECT c.CustomerID,
c.FullName,  -- CAST(c.FullName AS NVARCHAR(100)) chuyen thanh nvchar 
x.AvgTotalOrderValue2023,
y.AvgTotalOrderValue2024,
concat(cast((y.AvgTotalOrderValue2024 - x.AvgTotalOrderValue2023) / x.AvgTotalOrderValue2023 * 100 as decimal(10,2) ) , ' %') PercentageChange
from Customers c
 JOIN(
SELECT o.CustomerID,
sum(o.TotalAmount) AvgTotalOrderValue2023
FROM Orders o
WHERE YEAR(o.OrderTime) = '2023' 
and o.[Status] = 'Completed'
group by o.CustomerID
) x on x.CustomerID = c.CustomerID
 JOIN (
SELECT o.CustomerID,
sum(o.TotalAmount) AvgTotalOrderValue2024
FROM Orders o
WHERE YEAR(o.OrderTime) = '2024' 
and o.[Status] = 'Completed'
group by o.CustomerID
) y on y.CustomerID =c .CustomerID