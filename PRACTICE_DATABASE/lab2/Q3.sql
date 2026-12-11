
SELECT c.ID,
c.CategoryName,
x.[Total Products]
FROM Category C
JOIN (
SELECT sc.CategoryID,
count(p.ID) [Total Products]
FROM SubCategory sc 
JOIN Product p on p.SubCategoryID = sc.ID
GROUP BY sc.CategoryID
) x on x.CategoryID = c.ID
ORDER BY x.[Total Products],
c.ID