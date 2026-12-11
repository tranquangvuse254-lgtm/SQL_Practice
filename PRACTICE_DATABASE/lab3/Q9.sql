SELECT c.CustomerName [Name of Customer],
       FORMAT(o.OrderDate, 'dd/MM/yyyy') OrderDate,
       FORMAT(o.ShipDate, 'dd/MM/yyyy') ShipDate,
       o.ShipMode
FROM Orders o
JOIN Customer c ON c.ID = o.CustomerID
WHERE o.OrderDate =
 ( 
    SELECT MAX(OrderDate) FROM Orders
    )
ORDER BY c.CustomerName