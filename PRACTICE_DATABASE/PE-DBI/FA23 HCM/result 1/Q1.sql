SELECT e.EmployeeID,
e.FirstName,
e.LastName,
e.JobID
FROM Employees e
WHERE e.JobID = 'FI_ACCOUNT'

SELECT 
e.EmployeeID,
e.FirstName,
e.LastName,
e.Salary
from Employees e
WHERE e.Salary BETWEEN 10000 and 15000

SELECT j.JobID,
j.JobTitle,
j.max_salary
FROM Jobs j
WHERE j.JobTitle like '%Manager%'
ORDER BY max_salary ,
JobID DESC


SELECT 
e.EmployeeID,
e.FirstName,
e.LastName,
j.JobTitle,
d.DepartmentName,
e.HireDate
from Employees e 
join Departments d on e.DepartmentID = d.DepartmentID
join Jobs j on j.JobID = e.JobID
WHERE year(e.HireDate) = 2004
AND DATEPART(QUARTER, e.HireDate) = 2 -- neu quy 3 thi = 3

