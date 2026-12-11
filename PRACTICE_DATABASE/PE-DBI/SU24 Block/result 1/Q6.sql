with getyear as (
    SELECT YEAR(r.RentalDate) [year],
    MONTH(r.RentalDate) [month],
    count(r.RentalID) cnt
    from Rentals r
    group by YEAR(r.RentalDate),
    MONTH(r.RentalDate)

),
maxx as (
    SELECT *,
    RANK() OVER(
        partition by [year]
        order by cnt desc
    ) r
    FROM getyear gy
)
SELECT m.[year],
m.[month],
m.cnt
from maxx m
WHERE m.r = 1