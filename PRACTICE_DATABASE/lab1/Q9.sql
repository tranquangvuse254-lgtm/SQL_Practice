CREATE TRIGGER Tr2
on stocks
after DELETE
AS
BEGIN
SELECT d.product_id,
p.product_name,
d.store_id,
s.store_name,
d.quantity
from deleted d
JOIN products p on p.product_id = d.product_id
join stores s on s.store_id = d.store_id
END

