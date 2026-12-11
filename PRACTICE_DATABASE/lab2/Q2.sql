SELECT c.ID,
c.CategoryName,
x.sum [Total SubCategory]
from Category c
JOIN 
(SELECT s.CategoryID,
count(s.ID) sum
FROM SubCategory s
GROUP BY
s.CategoryID
) x on x.CategoryID = c.ID
ORDER BY x.[sum],
c.ID