with getyear as (
SELECT 
YEAR(r.RentalDate) [Year],
MONTH(r.RentalDate) [Month],
count(r.RentalID) NumberOfRentals
FROM Rentals r
GROUP BY
YEAR(r.RentalDate),
MONTH(r.RentalDate)
),
rank as (
    SELECT *,
    RANK() OVER(
        partition by [Year]
        ORDER BY NumberOfRentals desc
    ) rk
    from getyear g
)
SELECT r.[Year],
r.[Month],
r.NumberOfRentals
from rank r
WHERE r.rk = 1
ORDER BY r.[Year],
r.[Month]
