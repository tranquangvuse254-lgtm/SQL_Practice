select u.UniversityName, c.CountryName, f.FacultyName, p.ProgramName, p.DegreeType from University U
JOIN Country c on u.CountryCode = c.CountryCode
left join Faculty f on f.UniversityID = u.UniversityID
left join Program p on p.FacultyID = f.FacultyID
where c.CountryName = 'VietNam'
order by u.UniversityName, f.FacultyName desc, p.ProgramName
