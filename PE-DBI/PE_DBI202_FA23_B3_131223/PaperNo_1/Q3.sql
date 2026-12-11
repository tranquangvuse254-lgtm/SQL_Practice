-- Q3
SELECT e.EmployeeID, e.FirstName, e.LastName, e.Salary
FROM Employees e
WHERE e.Salary BETWEEN 10000 AND 15000