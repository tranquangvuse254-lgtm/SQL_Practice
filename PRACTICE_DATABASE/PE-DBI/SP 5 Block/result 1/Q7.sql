with getitem as (
    SELECT 
    m.Category,
    m.MenuItemID,
    m.Name,
    SUM(od.OrderID) sum
    FROM MenuItems m 
    JOIN OrderDetails od
        on od.MenuItemID = m.MenuItemID
    group by m.Category,
    m.MenuItemID,
    m.Name
),
rankitem as (
    SELECT *,
    RANK() OVER(
        partition by Category
        ORDER by g.sum desc
    ) as r
    from getitem g
),
getCustomer as (
    SELECT 
    ri.Category,
    ri.MenuItemID,
    ri.Name,
    c.CustomerID,
    c.FullName,
    SUM(od.Quantity) sum
    from rankitem ri
    JOIN OrderDetails od 
        on od.MenuItemID = ri.MenuItemID
    JOIN Orders o 
        on o.OrderID = od.OrderID
    JOIN Customers c
        on c.CustomerID = o.CustomerID
    WHERE ri.r = 1
    GROUP BY
    ri.Category,
    ri.MenuItemID,
    ri.Name,
    c.CustomerID,
    c.FullName
),
rankcustomer as (
    SELECT *,
    RANK() OVER(
        partition by g.Category
        ORDER by g.sum desc
    ) as r
    from getCustomer g
)
SELECT 
rc.Category,
rc.MenuItemID,
rc.Name,
rc.CustomerID,
rc.FullName,
rc.[sum] TotalQuantity
FROM rankcustomer rc
WHERE r = 1
ORDER BY rc.[sum]