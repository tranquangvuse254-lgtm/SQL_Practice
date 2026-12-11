WITH x AS (
    SELECT
        e.EmployeeID,
        e.FullName,
        e.Role,
        COUNT(o.OrderID) AS OrderCount
    FROM Employees e
    LEFT JOIN Orders o
        ON e.EmployeeID = o.EmployeeID
    GROUP BY
        e.EmployeeID,
        e.FullName,
        e.Role
)
SELECT
    EmployeeID,
    FullName,
    Role,
    OrderCount
FROM x
WHERE OrderCount > (
    SELECT AVG(1.0 * OrderCount)
    FROM x
)
ORDER BY
    OrderCount DESC,
    FullName ASC;