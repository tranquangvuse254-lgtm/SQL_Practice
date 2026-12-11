INSERT into Category(CategoryName)
VALUES('Sport')
INSERT into SubCategory(CategoryID,SubCategoryName)
VALUES (
    (select ID
    from Category
    WHERE CategoryName = 'Sport'),
'Tennis' 
 )
 INSERT into SubCategory(CategoryID,SubCategoryName)
VALUES (
    (select ID
    from Category
    WHERE CategoryName = 'Sport'),
'Football'
 )
