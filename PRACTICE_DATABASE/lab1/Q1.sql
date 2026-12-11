
SELECT c.customer_id,
c.first_name,
c.last_name,
c.email,
c.street,
c.city
FROM Customers c
WHERE c.city = 'Victoria'
order by c.first_name desc