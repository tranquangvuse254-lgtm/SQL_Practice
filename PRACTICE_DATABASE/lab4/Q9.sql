SELECT TOP 1 WITH TIES
        r.RegionDescription AS RegionDescription,
        e.Country,
        COUNT(*) as TotalOrders
FROM    Orders o
        JOIN Employees e ON e.EmployeeID  = o.EmployeeID
        JOIN EmployeeTerritories et ON et.EmployeeID = e.EmployeeID
        JOIN Territories t  ON t.TerritoryID = et.TerritoryID
        JOIN Region r ON r.RegionID    = t.RegionID
GROUP BY r.RegionDescription, e.Country
ORDER BY COUNT(*) DESC