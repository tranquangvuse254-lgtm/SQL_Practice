-- Q9
CREATE PROC pr1(@countryID VARCHAR(10), @jobtitle VARCHAR(100), @numberOfEmployees INT OUTPUT)
AS
	BEGIN
		SET @numberOfEmployees = (
		SELECT COUNT(e.EmployeeID)
		FROM Locations l JOIN Departments d ON (l.LocationID = d.LocationID) 
			 JOIN Employees e ON (d.DepartmentID = e.DepartmentID)
			 JOIN Jobs j ON (j.JobID = e.JobID)
		WHERE l.CountryID = @countryID AND j.JobTitle LIKE '%'+@jobtitle+'%'
		GROUP BY e.DepartmentID)
	END

DECLARE @num INT
EXEC pr1 'UK', 'Sales', @num OUTPUT
SELECT @num