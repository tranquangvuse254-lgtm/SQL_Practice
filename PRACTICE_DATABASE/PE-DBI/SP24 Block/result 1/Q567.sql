SELECT d.Code,
d.Name,
isnull(x.cnt,0)
FROM Departments d
LEFT JOIN (
SELECT s.department,
COUNT(distinct s.id) cnt
FROM Students s
JOIN enrollment e on e.studentId = s. id
join semesters se on se.id = e.semesterId
WHERE se.code = 'Sp2019_B5'
group by s.department
) x on x.department = d.Code
ORDER BY x.cnt ,
d.Name
GO;

with st as (
SELECT s.id,
s.name,
COUNT(e.studentId) cnt
 from Students s
 LEFT JOIN enrollment e on e.studentId = s.id
 GROUP BY
 s.id,
s.name
),
getrank as (
    SELECT *,
    RANK() OVER (
        order by x.cnt desc
    ) r1,
    RANK() OVER (
        order by x.cnt 
    ) r2
     from st x
)
SELECT gr.id,
gr.name,
gr.cnt
from getrank gr
WHERE r1 = 1 or r2 = 1
ORDER BY gr.id,
gr.cnt DESC
go;

SELECT e.enrollmentId,
c.id,
c.title,
s.id,
s.name,
se.code,
x.[sum]
from enrollment e 
join Students s on s.id = e.studentId
JOIN semesters se on se.id = e.semesterId
join Courses c on c.id = e.courseId
join (
SELECT e.enrollmentId,
sum(m.mark * a.[percent]) sum
from enrollment e 
join marks m on m.enrollmentId = e.enrollmentId
JOIN Assessments a on a.id = m.assessmentId
GROUP BY e.enrollmentId
)x on x.enrollmentId = e.enrollmentId
WHERE c.title = 'Project management'
ORDER BY s.id
go;


CREATE or ALTER PROCEDURE P2 
@courseCode varchar(20),
@numberOfEnrollment int OUTPUT
AS
BEGIN
SET @numberOfEnrollment = (
    select count( distinct e.courseId)
    from enrollment e
)
end
declare @x int
exec P2 'DBI202', @x output
select @x as NumberOfEnrollments
go;

CREATE or alter TRIGGER Tr_insert_enrollment
on enrollment
after INSERT 
AS
BEGIN
    INSERT into marks (enrollmentId, assessmentId, mark)
    SELECT i.enrollmentId,
    a.id,
    NULL
     from inserted i 
     join Assessments a on a.courseId = i.courseId
END

insert into enrollment(enrollmentId, studentId, courseId, semesterId)
values (600,9,11,4),
(601,10,1,5)

DELETE From enrollment
WHERE enrollmentId in ('600', '601')
SELECT * from enrollment

SELECT * from marks
go;

UPDATE Students 
set department = (
    select Code from Departments
    WHERE name = 'Computer Science'
)
WHERE id = 1
SELECT * from Students
