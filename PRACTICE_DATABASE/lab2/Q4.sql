
SELECT s.ID,
s.SubCategoryName as [Sub Category Name],
x.[Total Products]
FROM SubCategory S
JOIN (
SELECT p.SubCategoryID,
COUNT(p.ID) [Total Products]
FROM Product p
GROUP BY p.SubCategoryID
) x on x.SubCategoryID = s.ID
ORDER BY x.[Total Products]