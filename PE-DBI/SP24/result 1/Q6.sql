select a.id as airline_id, a.name as airline_name, 
count(f.id)
from airline a 
join flight f on a.id = f.airline_id
where a.name not in ('Vietnam Airlines', 'Air France' , 'Lufthansa Airlines')
group by a.id, a.name
having count(f.id) >
(SELECT max(cnt) from(
select COUNT(f.id) cnt
from airline a 
join flight f on a.id = f.airline_id
where a.name in ('Vietnam Airlines', 'Air France' , 'Lufthansa Airlines')
GROUP BY airline_id
) as x
)