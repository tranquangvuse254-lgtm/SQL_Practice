-- Q5
SELECT e.EmployeeID, e.FirstName, e.LastName, j.JobTitle, d.DepartmentName, e.HireDate 'yearHireDate'
FROM Employees e, Departments d, Jobs j
WHERE e.DepartmentID = d.DepartmentID AND e.JobID = j.JobID
	AND YEAR(e.HireDate) = 2004 AND MONTH(e.HireDate) BETWEEN 4 AND 6