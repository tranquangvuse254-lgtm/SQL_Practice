SELECT sc.ID,
sc.SubCategoryName,
x.NumberOfProducts
from SubCategory sc 
 JOIN (
select p.SubCategoryID,
count(p.ID) NumberOfProducts
from Product p 
GROUP BY p.SubCategoryID
having count(p.ID) > 100

) x on x.SubCategoryID = sc.ID
ORDER BY x.NumberOfProducts desc


SELECT p.ID,
p.ProductName,
COUNT(o.Quantity) 
from Product p 
JOIN OrderDetails o on o.ProductID = p.ID
group by 
 p.ID,
p.ProductName
having  COUNT(o.Quantity) = (
SELECT 
max(x.cnt) 
from (
SELECT od.ProductID,
COUNT(od.OrderID) cnt
from OrderDetails od
GROUP BY od.ProductID
) x
)


with x as (
SELECT c.ID,
c.CustomerName
,count(o.ID) cnt
 from Customer C
 join Orders o on o.CustomerID = c.ID 
 GROUP BY c.ID,
 c.CustomerName
),
y as (
    SELECT *,
    RANK() OVER(
        ORDER BY a.cnt desc
    ) r
    FROM x a
)
SELECT y.ID,
y.CustomerName,
y.cnt
 from y
 WHERE y.r = 1

-- with x as (
--  SELECT p.ID,
--  p.ProductName,
--  p.UnitPrice,
-- sc.ID SubCategoryID
--  from Product p 
--  JOIN SubCategory sc on sc.ID = p.SubCategoryID
-- ),
-- maxx as (
--     SELECT *,
--     RANK() OVER (
--         order By x.UnitPrice desc
--     ) r1
--     from x
-- ),
-- minn as (
--     SELECT *,
--     RANK() OVER (
--         order By x.UnitPrice
--     ) r2
--     from x
-- )
-- SELECT  * from x


with x as (
    SELECT 
    p.ID ,
    p.ProductName,
    p.UnitPrice,
    p.SubCategoryID
    from Product p 

),
rankk as (
    SELECT *,
    RANK() OVER(order by x.UnitPrice desc) r1,
    RANK() OVER(order by x.UnitPrice ) r2
    from x 
)
SELECT r.ID,
r.ProductName,
round(r.UnitPrice, 4),
r.SubCategoryID
from rankk r
WHERE r2 <= 5 or r1 <= 5
ORDER by r.UnitPrice desc









