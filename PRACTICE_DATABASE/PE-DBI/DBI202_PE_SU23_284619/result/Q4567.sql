select s.id,
s.name,
s.department,
sm.code,
sm.[year],
c.title
from Students s
JOIN enroll e on e.studentId = s.id
join semesters sm on sm.id = e.semesterId
join Courses c on c.id = e.courseId
WHERE c.title = 'Operating Systems'
ORDER BY sm.[year],
sm.code,
s.id


SELECT c.id CourseId,
c.code,
c.title,
isnull(x.NumberOfEnrolledStudents,0) NumberOfEnrolledStudents
from Courses c 
LEFT JOIN (
SELECT e.courseId,
count( distinct e.studentId) NumberOfEnrolledStudents
from enroll e 
join semesters s on s.id = e.semesterId
and s.[year] = 2019
GROUP BY e.courseId
) x on x.courseId = c.id

SELECT * from Assessments



