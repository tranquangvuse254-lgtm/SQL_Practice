WITH x AS (
    SELECT sc.ID SubCategoryID, 
    COUNT(p.ID) NumberOfProduct
    FROM SubCategory sc
    JOIN Product p ON p.SubCategoryID = sc.ID
    GROUP BY sc.ID
)
SELECT * FROM 
(SELECT TOP 5 * FROM x 
ORDER BY NumberOfProduct DESC, x.SubCategoryID) a
UNION ALL
SELECT * FROM 
(SELECT TOP 5 * FROM x 
ORDER BY NumberOfProduct ASC, x.SubCategoryID) b
ORDER BY NumberOfProduct DESC, 
SubCategoryID