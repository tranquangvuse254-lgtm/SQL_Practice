SELECT c.customer_id, 
c.first_name, 
c.last_name, 
COUNT(o.order_id) AS NumberOfOrder
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, 
c.first_name, 
c.last_name
HAVING COUNT(o.order_id) = (
    SELECT MAX(cnt)
    FROM (
        SELECT COUNT(*) AS cnt 
        FROM orders 
        GROUP BY customer_id) t
)
 