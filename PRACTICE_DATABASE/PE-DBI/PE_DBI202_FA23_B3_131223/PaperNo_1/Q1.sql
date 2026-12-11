-- Q1
CREATE TABLE Orders (
	OrderID INT PRIMARY KEY,
	Odate DATE
)

CREATE TABLE Customers (
	CustID INT PRIMARY KEY,
	OrderID INT REFERENCES Orders(OrderID),
	Cname VARCHAR(100),
	City VARCHAR(100)
)

CREATE TABLE Items (
	ItemID INT PRIMARY KEY,
	Unit_Price DECIMAL(10)
)

CREATE TABLE Order_Item (
	OrderID INT REFERENCES Orders(OrderID),
	ItemID INT REFERENCES Items(ItemID),
	PRIMARY KEY(OrderID, ItemID)
)