SELECT  e.EmployeeID AS ID,
        e.LastName + ' ' + e.FirstName AS FullName,
        format(e.BirthDate, 'dd-MM-yyyy') AS [Date of Birth],
        e.HomePhone AS HomePhone,
        e.Title AS Title,
        e.City + ' (' + e.Country + ')' AS [City (Country)],
        CASE WHEN e.BirthDate = (SELECT MAX(BirthDate) FROM Employees)
             THEN 'Youngest'
             ELSE 'Oldest'
        END AS Note
FROM    Employees e
WHERE   e.BirthDate = (SELECT MAX(BirthDate) FROM Employees)
     OR e.BirthDate = (SELECT MIN(BirthDate) FROM Employees)
ORDER BY Note DESC, FullName ASC