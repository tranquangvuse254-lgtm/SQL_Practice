WITH x AS (
    SELECT sc.ID, 
    sc.SubCategoryName AS [Sub Category Name], 
    COUNT(p.ID) AS [Total Products]
    FROM SubCategory sc
    JOIN Product p ON p.SubCategoryID = sc.ID
    GROUP BY sc.ID, sc.SubCategoryName
)
SELECT * FROM 
(SELECT TOP 3 * FROM x 
ORDER BY [Total Products] DESC, ID) a
UNION ALL
SELECT * FROM 
(SELECT TOP 3 * FROM x 
ORDER BY [Total Products] ASC, ID) b
ORDER BY [Total Products] DESC, 
ID