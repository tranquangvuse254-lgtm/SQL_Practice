with getc as (
SELECT 
c.id,
c.code,
c.title,
count( distinct a.[type]) NumberOfAssessmentTypes,
count(a.courseId)  NumberOfAssessments
from Courses c
JOIN Assessments a on a.courseId = c.id
group by 
c.id,
c.code,
c.title
),
y as (
    SELECT *,
    rank() over(
        order by x.NumberOfAssessments desc
    ) r
    from getc x
)
SELECT y.id,
y.code,
y.title,
y.NumberOfAssessmentTypes,
y.NumberOfAssessments
from  y
WHERE y.r = 1