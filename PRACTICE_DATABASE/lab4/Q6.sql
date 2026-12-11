SELECT  e.EmployeeID  AS ID,
        e.LastName,
        e.FirstName,
        e.Title,
        COUNT(o.OrderID)    AS [Total Orders]
FROM    Employees e
        LEFT JOIN Orders o
               ON o.EmployeeID = e.EmployeeID
              AND YEAR(o.OrderDate) = 1998
GROUP BY e.EmployeeID, e.LastName, e.FirstName, e.Title
ORDER BY e.EmployeeID