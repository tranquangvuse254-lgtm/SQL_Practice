SELECT p.ProgramName, f.FacultyName, u.UniversityName
FROM Program p
INNER JOIN Faculty f ON p.FacultyID = f.FacultyID
INNER JOIN University u ON f.UniversityID = u.UniversityID
INNER JOIN Country c ON u.CountryCode = c.CountryCode
WHERE c.CountryName = 'United States';
