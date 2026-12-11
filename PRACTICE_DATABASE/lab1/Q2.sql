SELECT order_id, 
order_date, 
required_date, 
shipped_date, 
store_id
FROM orders
WHERE order_date >= '2016-03-01' AND order_date < '2016-04-01'
  AND shipped_date > required_date
ORDER BY store_id ASC
