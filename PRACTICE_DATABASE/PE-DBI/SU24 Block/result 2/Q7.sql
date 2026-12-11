SELECT
    rl.RentalLocationID,
    rl.LocationName,
    cc.CategoryID,
    cc.CategoryName,
    COUNT(c.CarID) AS NumberOfCars
FROM RentalLocations rl
CROSS JOIN CarCategories cc
LEFT JOIN Cars c
    ON c.CurrentLocationID = rl.RentalLocationID
    AND c.CategoryID = cc.CategoryID
WHERE rl.LocationName IN (
    'Downtown Office',
    'Northside Branch',
    'Airport Terminal'
)
GROUP BY
    rl.RentalLocationID,
    rl.LocationName,
    cc.CategoryID,
    cc.CategoryName
ORDER BY
    rl.LocationName DESC,
    cc.CategoryName ASC