SELECT s.ID,
s.SubCategoryName as [Sub Category Name],
COUNT(p1.ID) [Total Products]
FROM SubCategory S 
JOIN Product p1 on p1.SubCategoryID = s.ID
GROUP BY s.ID,
s.SubCategoryName 
HAVING COUNT(p1.ID) = (
    select MIN(x.[Total Products]) from
    (
SELECT p.SubCategoryID,
COUNT(p.ID) [Total Products]
FROM Product p
GROUP BY p.SubCategoryID
) x
)
