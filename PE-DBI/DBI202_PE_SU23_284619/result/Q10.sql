INSERT into Students(id,name,birthdate, gender, department)
VALUES( 110,
        'Mary Jane',
        '20010512',
        'Female',
        (select Code
         from Departments 
         WHERE Name = 'Business Administration'))
         SELECT * from Students