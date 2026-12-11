SELECT  
    e.EmployeeID AS ID,
    e.LastName + ' ' + e.FirstName AS FullName,
    format(e.BirthDate, 'dd-MM-yyyy') AS [Date of Birth], 
    e.HomePhone AS HomePhone,
    e.Title AS Title,
    e.City + ' (' + e.Country + ')' AS [City (Country)]
FROM Employees e
ORDER BY FullName, ID

