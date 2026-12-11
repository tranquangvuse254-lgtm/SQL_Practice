CREATE table  Products (
    ProductNo VARCHAR(20) primary key,
    Name NVARCHAR(100),
    Description NVARCHAR(255),
    Category NVARCHAR(100)
)
CREATE table Orders (
    OrderID int primary key,
    Time DATETIME
)
CREATE table Promotions (
    PromoCode VARCHAR(30) PRIMARY KEY,
    Description NVARCHAR(200),
    [Percent] FLOAT,
    ProductNo VARCHAR(20),
    OrderID int,
    foreign key (ProductNo) references Products(ProductNo),
    foreign key (OrderID) references Orders(OrderID)

)
CREATE TABLE include (
    quantity int ,
    UnitPrice FLOAT,
    ProductNo VARCHAR(20),
    OrderID int,
    PromoCode VARCHAR(30),
    primary key (ProductNo, OrderID),
    foreign key (ProductNo) references Products(ProductNo),
    foreign key (OrderID) references Orders(OrderID),
    foreign key (PromoCode) references Promotions(PromoCode)

)

