update m
SET Price = m.Price *(1+0.1)
 from MenuItems m
WHERE Category = 'Main Course'

select * from MenuItems