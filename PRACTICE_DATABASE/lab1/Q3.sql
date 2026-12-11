SELECT p.product_id,
 p.product_name, 
 p.model_year, 
 p.brand_name, 
 s.store_name, 
 st.quantity
FROM stocks st
JOIN products p ON p.product_id = st.product_id
JOIN stores s ON s.store_id = st.store_id
WHERE p.brand_name = 'Surly' 
AND s.store_name = 'Baldwin Bikes'