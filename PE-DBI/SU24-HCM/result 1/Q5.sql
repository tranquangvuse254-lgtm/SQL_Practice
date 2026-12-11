-- SELECT ps.SubcategoryID,
-- ps.Name,
-- ps.Category,
-- x.cnt
-- FROM ProductSubcategory ps
-- JOIN (
-- SELECT p.SubcategoryID,
-- COUNT(distinct p.ProductID) cnt
-- FROM Product p
-- GROUP BY p.SubcategoryID
-- ) x on x.SubcategoryID = ps.SubcategoryID
-- ORDER BY Category ,
-- cnt desc 

-- SELECT 
-- p.ProductID,
-- p.Name,
-- SUM(pr.Quantity) NumberOfProducts
-- FROM Product p
-- JOIN ProductInventory pr on pr.ProductID = p.ProductID
-- GROUP BY 
-- p.ProductID,
-- p.Name
-- HAVING SUM(pr.Quantity) = (
-- SELECT MAX(x.[sum]) FROM (
-- SELECT pi.ProductID,
--  sum(pi.Quantity) sum
-- FROM ProductInventory pi
-- GROUP BY pi.ProductID
-- ) x
-- )

-- with x as (
--     SELECT 
--     ps.Category,
--     ps.Name,
--     COUNT( distinct p.ProductID) cnt
--     FROM ProductSubcategory Ps
--     JOIN Product p on p.SubcategoryID = ps.SubcategoryID
--     GROUP BY 
--     ps.Category,
--     ps.Name
-- ),
-- y as (
--     SELECT *,
--     RANK() OVER(
--         partition by x.Category
--         ORDER BY x.cnt desc
--     ) r
--      from x
-- )
-- SELECT y.Category,
-- y.Name,
-- y.cnt
--  FROM y
--  WHERE r = 1
-- select * from ProductSubcategory

create TRIGGER tr_insert_Product_Subcategory 
on Product
INSTEAD OF INSERT 
AS
BEGIN
insert into Product(ProductID, Name, Cost, Price, SubcategoryID, SellStartDate)
SELECT 
i.ProductID,
i.Name,
i.Cost,
i.Price,
i.SubcategoryID,
i.SellStartDate
from inserted i 
END
insert into Product(ProductID, Name, Cost, Price, SubcategoryID, SellStartDate)
values (1005, 'Product Test', 12, 15, 1, '2021-10-25')



-- DELETE ProductModel
-- WHERE ModelID = 33
-- DELETE Product
-- WHERE ModelID = 33

-- Q10
DELETE ProductInventory
WHERE ProductID in (
    select ProductID
    from Product
    WHERE ModelID = 33
)

SELECT * from ProductModel -- 1
SELECT * from Product -- 3 707 708 711
WHERE ModelID = 33

SELECT * from ProductInventory --3
WHERE ProductID in ('707', '708' ,'711')



create table Departments (
    DeptID VARCHAR(20) PRIMARY KEY,
    name NVARCHAR(200),
    office NVARCHAR(100)
)
CREATE TABLE Employees (
    EmpCode VARCHAR(20) primary key,
    Name nvarchar(50),
    BirthDate date,
     DeptID VARCHAR(20),
    foreign key (DeptID) REFERENCES Departments(DeptID)
)
CREATE TABLE Dependants(
    Number int,
    Name NVARCHAR(50),
    BirthDate date,
    Role NVARCHAR(30),
    EmpCode VARCHAR(20),
    PRIMARY key (Number, EmpCode),
    FOREIGN KEY (EmpCode) references Employees(EmpCode)
)




