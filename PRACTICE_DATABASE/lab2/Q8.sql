select o.ID as OrderID, 
FORMAT(o.OrderDate, 'dd/MM/yyyy') as OrderDate, tvc.TotalAmount
from Orders o
join(
select od.OrderID, sum(od.Quantity * od.SalePrice * (1 - od.Discount)) TotalAmount
from OrderDetails od
group by od.OrderID
having sum(od.Quantity * od.SalePrice * (1 - od.Discount)) >= 10000
) tvc on o.ID = tvc.OrderID
order by tvc.TotalAmount desc