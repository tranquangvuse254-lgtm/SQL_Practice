
SELECT 
oi.item_id,
p.brand_name,
AVG(oi.quantity * oi.list_price) Average_Of_Price
from order_items oi
LEFT JOIN products p
on p.product_id = oi.product_id
group by 
oi.item_id,
p.brand_name
having AVG(oi.quantity * oi.list_price) > 1500

ORDER BY Average_Of_Price  desc