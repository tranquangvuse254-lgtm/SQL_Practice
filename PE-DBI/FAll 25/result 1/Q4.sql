SELECT t.TableID , t.Capacity, t.[Location], c.CustomerID, c.FullName
from Tables t
LEFT JOIN ReservationTables rt on rt.TableID = t.TableID
LEFT JOIN Reservations r on r.ReservationID = rt.ReservationID
LEFT JOIN Customers c on c.CustomerID = r.CustomerID 
and YEAR(r.ReservationTime ) = 2025
and MONTH(r.ReservationTime ) = 09
where t.[Location] like '%Khu A%'
 or  t.[Location] like '%Khu B%' 
 or t.[Location] like '%Khu C%'

