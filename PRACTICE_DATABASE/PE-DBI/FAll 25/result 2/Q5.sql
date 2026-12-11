SELECT c.CustomerID,
c.FullName,
isnull(x.NumberOfOrders,0),
isnull(x.TotalAmount, 0 )
FROM Customers C
LEFT JOIN (
SELECT  o.CustomerID,
SUM(  o.TotalAmount) TotalAmount,
COUNT( o.OrderID) NumberOfOrders
from Orders o
WHERE YEAR(o.OrderTime) = 2025
and o.[Status] = 'Completed'
GROUP by o.CustomerID
) x on x.CustomerID = c.CustomerID
 where c.FullName like N'Nguyễn%' 
  or c.FullName like N'Bùi%'
