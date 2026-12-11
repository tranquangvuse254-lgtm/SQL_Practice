SELECT s.store_id [Store ID], 
s.store_name [Store Name], 
COUNT(o.order_id) AS NumberOfOrdersIn2018
FROM stores s
LEFT JOIN orders o ON o.store_id = s.store_id 
AND YEAR(o.order_date) = 2018
GROUP BY s.store_id, s.store_name
ORDER BY NumberOfOrdersIn2018 DESC