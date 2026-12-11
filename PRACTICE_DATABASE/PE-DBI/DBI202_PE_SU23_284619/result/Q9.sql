CREATE or ALTER TRIGGER Tr1 
on enroll
after INSERT
AS
BEGIN
UPDATE m
SET mark = 0
from marks m
JOIN inserted i on i.enrollId = m.enrollId
JOIN Assessments a on a.id = m.assessmentId
end 

insert into enroll(enrollid, studentid, courseId, semesterId)
values (600,9,11,4)
SELECT * from enroll

DELETE from enroll
WHERE enrollId = 600
SELECT * from marks