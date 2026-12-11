select p.ProgramName, f.FacultyName, u.UniversityName
 from program p
  join Faculty f on p.FacultyID = f.FacultyID
  join University u on f.UniversityID = u.UniversityID
  join Country c on u.CountryCode = c.CountryCode
  where c.CountryName = 'United States'

  select * from Program, University, Faculty
  