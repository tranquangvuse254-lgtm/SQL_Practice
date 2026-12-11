with x as (
SELECT 
st.store_name,
s.staff_id,
s.first_name,
s.last_name,
COUNT(o.order_id) cnt
from stores st
join staffs s on s.store_id = st.store_id
left JOIN orders o on o.staff_id = s.staff_id
GROUP BY
st.store_name,
s.staff_id,
s.first_name,
s.last_name
),
rk as (
        SELECT *,
        RANK() OVER(
                partition by x.store_name
                ORDER BY x.cnt desc
        ) rankk
        from x
)
SELECT r.store_name,
r.staff_id,
r.first_name,
r.last_name,
r.cnt NumberOfOrder
from rk r
WHERE r.rankk = 1