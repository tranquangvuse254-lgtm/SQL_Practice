-- Q6
SELECT l.LocationID, l.StreetAddress, l.City, l.StateProvince, l.CountryID, COUNT(d.LocationID) 'NumberOfDepartments'
FROM Locations l FULL JOIN Departments d ON (l.LocationID = d.LocationID)
GROUP BY l.LocationID, l.StreetAddress, l.City, l.StateProvince, l.CountryID
ORDER BY COUNT(d.LocationID) ASC, l.LocationID DESC