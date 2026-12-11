SELECT c.CustomerID, c.FullName, 
COUNT(x.OrderID) AS NumberOfOrders,
ISNULL(SUM(x.TotalAmount), 0)
from Customers C
LEFT JOIN 
(select o.OrderID, o.CustomerID, o.TotalAmount
 from Orders o
 WHERE YEAR(o.OrderTime)  = 2025) x on x.CustomerID = c.CustomerID
WHERE c.FullName LIKE N'Nguyễn%' OR c.FullName LIKE N'Bùi%'
 GROUP BY c.CustomerID, c.FullName

