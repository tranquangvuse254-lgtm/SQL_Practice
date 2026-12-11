SELECT 
o.OrderID,
o.OrderDate,
c.FullName,
c.PhoneNumber,
r.TableNumber,
r.Capacity
from Orders o
JOIN RestaurantTables r on r.TableID = o.TableID
JOIN Customers c on c.CustomerID = o.CustomerID
WHERE o.OrderDate BETWEEN '20241101' and '20241231'
and r.Capacity = 6 