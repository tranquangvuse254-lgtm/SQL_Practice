
Tháng 1	January	Jan.	
Tháng 2	February	Feb.	
Tháng 3	March	Mar.	
Tháng 4	April	Apr.	
Tháng 5	May	Không có	
Tháng 6	June	Jun.	
Tháng 7	July	Jul.	
Tháng 9	September	Sep. / Sept.	
Tháng 8	August	Aug.	
Tháng 10	October	Oct.	
Tháng 11	November	Nov.	
Tháng 12	December	Dec.	




CREATE FUNCTION FunctionName (
    @Parameter1 datatype,
    @Parameter2 datatype
)
RETURNS datatype
AS
BEGIN
    DECLARE @Result datatype;

    -- xử lý logic
    SET @Result = ...;

    RETURN @Result;
END;



UPDATE e
SET e.Salary = e.Salary * 1.1
FROM Employees e
JOIN Departments d
    ON e.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'IT';



DELETE e
FROM Employees e
JOIN Departments d
    ON e.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'IT';



4. Hàm xử lý chuỗi (String Functions)
Hàm	Chức năng	Ví dụ
LEN()	Độ dài chuỗi	LEN(Name)
LEFT()	Lấy ký tự bên trái	LEFT(Name, 3)
RIGHT()	Lấy ký tự bên phải	RIGHT(Name, 3)
SUBSTRING()	Cắt chuỗi	SUBSTRING(Name, 1, 3)
UPPER()	Chuyển thành chữ hoa	UPPER(Name)
LOWER()	Chuyển thành chữ thường	LOWER(Name)
LTRIM()	Xóa khoảng trắng bên trái	LTRIM(Name)
RTRIM()	Xóa khoảng trắng bên phải	RTRIM(Name)
TRIM()	Xóa khoảng trắng hai bên	TRIM(Name)
CHARINDEX()	Tìm vị trí ký tự/chuỗi	CHARINDEX('a', Name)
REPLACE()	Thay thế chuỗi	REPLACE(Name, 'A', 'B')
CONCAT()	Nối chuỗi	CONCAT(FirstName, LastName)


CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY
);

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    DepartmentID INT UNIQUE,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);


CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY
);

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    FOREIGN KEY (EmployeeID) REFERENCES Department(DepartmentID)
);