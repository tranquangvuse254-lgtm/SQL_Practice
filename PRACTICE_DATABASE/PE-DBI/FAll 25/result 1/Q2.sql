SELECT c.CustomerID, c.FullName, rs.ReservationTime, rt.TableID, t.[Location]
 from Customers  c
join Reservations rs on c.CustomerID = rs.CustomerID
join ReservationTables rt on rt.ReservationID = rs.ReservationID
join Tables t on t.TableID = rt.TableID
and YEAR(rs.ReservationTime) = 2025 and t.[Location] LIKE '%Khu A%'