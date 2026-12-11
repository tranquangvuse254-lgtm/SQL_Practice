SELECT * 
from MedicalRecords m
where m.Treatment = 'Surgery' and YEAR(m.RecordDate)  = 2020