create table Products (
    ProductNo VARCHAR(30) primary key ,
    Name nvarchar(50),
    Description NVARCHAR(255),
    Category NVARCHAR(50)
)
CREATE TABLE Colors(
    ColorCode varchar(25) primary key,
    Name NVARCHAR(100)
)
CREATE TABLE Sizes (
    SizeCode VARCHAR(15) primary key,
    Description NVARCHAR(200)
)
CREATE TABLE Has(
    ColorCode varchar(25),
    ProductNo VARCHAR(30),
    SizeCode VARCHAR(15),
    quantity int,
    Price decimal(10,2),
    PRIMARY KEY(ColorCode, ProductNo, SizeCode),
    FOREIGN KEY (ProductNo) references Products(ProductNo),
    FOREIGN KEY (ColorCode) references Colors(ColorCode),
    FOREIGN KEY (SizeCode) references Sizes(SizeCode)

)