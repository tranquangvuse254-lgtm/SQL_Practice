SELECT 
e.EmployeeID,
e.FullName as EmployeeFullName,
e.Role,
o.OrderID,
o.OrderDate,
c.CustomerID,
c.FullName
FROM Employees e
LEFT JOIN Orders o on o.EmployeeID = e.EmployeeID
and o.OrderDate BETWEEN '20250301' and '20250430'
LEFT JOIN Customers c on c.CustomerID = o.CustomerID
WHERE e.Role = 'Chef'
ORDER BY 
e.FullName,
o.OrderID desc
