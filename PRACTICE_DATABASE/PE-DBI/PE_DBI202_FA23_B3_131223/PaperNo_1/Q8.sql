-- Q8
SELECT j.JobID, j.JobTitle, COUNT(e.JobID) 'NumberOfEmployees', AVG(e.Salary) 'AverageOfSalary'
FROM Jobs j JOIN Employees e ON (j.JobID = e.JobID)
GROUP BY j.JobID, j.JobTitle
HAVING COUNT(e.JobID) >= 20
ORDER BY AVG(e.Salary) ASC