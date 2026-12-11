WITH x as (
    SELECT e.enrollId,
    sum(a.[percent] * m.mark)  s
    from Assessments a 
    join marks m 
    on m.assessmentId = a.id 
    join enroll e on e.courseId = a.courseId
    and e.enrollId = m.enrollId
    group by e.enrollId
)
SELECT e.enrollId,
c.id CourseId,
c.title,
s.id StudentId,
s.name StudentName,
sm.id semesterId,
sm.code SemesterCode,
x.s
from Courses c
LEFT JOIN enroll e on e.courseId = c.id
LEFT JOIN Students s on s.id = e.studentId
LEFT JOIN semesters sm on sm.id = e.semesterId
 JOIN x on x.enrollId = e.enrollId
WHERE c.title =  'Introduction to Databases'
ORDER BY s.id ,
sm.id desc
 
SELECT * from marks
SELECT * from enroll








-- with x as (
--     SELECT 
--     e.enrollId,
--     c.id CourseId,
--     c.title,
--     s.id StudentId,
--     s.name StudentName,
--     sm.id semesterId,
--     sm.code SemesterCode
--     from Courses c
--     LEFT JOIN enroll e on e.courseId = c.id
--     LEFT JOIN Students s on s.id = e.studentId
--     LEFT JOIN semesters sm on sm.id = e.semesterId
-- ),
-- y as (
--     SELECT
-- )

