SELECT c.CustomerID, c.FullName, od.ItemID, m.ItemName 
 from Customers c 
 join Orders o on o.CustomerID = c.CustomerID
 join OrderDetails od on od.OrderID = o.OrderID
 join MenuItems m on m.ItemID = od.ItemID
where c.FullName =N'Nguyễn Hoài Phương'