-- Q4
SELECT j.JobID, j.JobTitle, j.max_salary
FROM Jobs j
WHERE j.JobTitle LIKE '%Manager%'
ORDER BY j.max_salary ASC, j.JobID DESC