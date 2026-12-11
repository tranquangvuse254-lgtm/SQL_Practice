SELECT cc.CategoryID,
cc.CategoryName,
isnull(sum(x.cnt),0) cnt
from CarCategories cc
left join Cars c on c.CategoryID = cc.CategoryID
LEFT JOIN (
SELECT r.CarID,
 COUNT(r.RentalID) cnt
from Rentals r
where r.RentalDate >= '2019-01-01' and 
 r.RentalDate <= '2019-03-31'
 group by r.CarID
) x on c.CarID = x.CarID
group by cc.CategoryID,
cc.CategoryName
ORDER BY cnt desc, 
cc.CategoryName