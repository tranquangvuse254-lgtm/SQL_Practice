SELECT c.ID,
c.CustomerName,
c.City,
c.[State],
FORMAT(o.OrderDate , 'dd/MM/yyyy') [Ordered Date],
FORMAT(o.ShipDate , 'dd/MM/yyyy') [Shipped Date]
FROM Customer c 
JOIN Orders o on o.CustomerID = c.ID
WHERE o.OrderDate >= '2017/12/05' 
and o.OrderDate <= '2017/12/10'
and o.ShipDate - o.OrderDate < 2
ORDER BY o.OrderDate,
c.CustomerName