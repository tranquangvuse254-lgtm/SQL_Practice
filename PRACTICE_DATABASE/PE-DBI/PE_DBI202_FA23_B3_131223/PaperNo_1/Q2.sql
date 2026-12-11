-- Q2
SELECT e.EmployeeID, e.FirstName, e.LastName, j.JobID
FROM Jobs j, Employees e
WHERE j.JobID = e.JobID AND j.JobID = 'FI_ACCOUNT'
