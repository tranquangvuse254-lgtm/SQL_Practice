SELECT *
from Employees
WHERE [Position] = 'Mechanic' or [Position] = 'Driver' 

SELECT 
c.CarID,
c.Maker,
c.Model,
c.[Year],
c.LicensePlate,
 c.[Status],
 r.RentalLocationID,
 r.LocationName
FROM Cars c
JOIN RentalLocations r on c.CurrentLocationID = r.RentalLocationID
WHERE c.[Status] = 'Available'
and (r.LocationName = 'Waterfront' or r.LocationName = 'Central Park')

SELECT 
r.RentalID,
r.RentalDate,
c.CarID,
c.Maker,
c.Model,
cc.CategoryName,
rl.LocationName
FROM Cars c
JOIN Rentals r on r.CarID = c.CarID
JOIN RentalLocations rl on r.RentalLocationID = rl.RentalLocationID
JOIN CarCategories cc on cc.CategoryID = c.CategoryID
WHERE YEAR(r.RentalDate) = 2020 and rl.LocationName = 'Westside Depot'
ORDER BY r.RentalDate desc

SELECT 
cc.CategoryID,
cc.CategoryName,
isnull(x.cnt, 0) NumberOfRentals
from CarCategories cc 
LEFT JOIN (
SELECT c.CategoryID,
COUNT(r.RentalID) cnt
FROM Cars c
JOIN Rentals r on r.CarID = c.CarID
WHERE r.RentalDate BETWEEN '20190101' and '20190331'
group by c.CategoryID
) x on x.CategoryID = cc.CategoryID
ORDER BY 
x.cnt desc,
cc.CategoryName