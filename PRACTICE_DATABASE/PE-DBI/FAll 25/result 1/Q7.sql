SELECT x.CustomerID, c.FullName, CAST(x.AvgTotalOrderValue1 as DECIMAL(10,2)) as AvgTotalOrderValue2024 , CAST(x.AvgTotalOrderValue as decimal(10,2) )   as AvgTotalOrderValue2025 ,
CONCAT( CAST(((x.AvgTotalOrderValue - x.AvgTotalOrderValue1) / x.AvgTotalOrderValue1 * 100)  as decimal (10,2)), '%' ) PercentageChange  
 from Customers c join 
  ( select o.CustomerID, 

   AVG(case
   when YEAR(o.OrderTime) = 2023
   then o.TotalAmount
   end) AvgTotalOrderValue,

    AVG(case
   when YEAR(o.OrderTime) = 2024
   then o.TotalAmount
   end) AvgTotalOrderValue1

    from Orders o
    WHERE o.[Status] = 'Completed' and YEAR(o.OrderTime) in (2023, 2024)
    GROUP BY o.CustomerID

    having COUNT(case when YEAR(o.OrderTime ) = 2023 then 1 end) > 0
    and COUNT(case when YEAR(o.OrderTime ) = 2024 then 1 end) > 0
  ) x on x.CustomerID= c.CustomerID
