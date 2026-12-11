CREATE or ALTER TRIGGER trg_UpdateTotalAmount 
on OrderDetails
after INSERT, delete, UPDATE
AS
BEGIN
    UPDATE o
    set o.TotalAmount = (
        select 
        ISNULL(sum(od.Quantity * od.Price), 0) TotalAmount
         from OrderDetails od
         WHERE o.OrderID = od.OrderID
    )
     from Orders o
     WHERE o.OrderID in (
        select OrderID from deleted
        UNION
        select OrderID from inserted
     )
END


-- test case 1 -> TotalAmount of the orders with OrderID = 3 and OrderID = 5 will be updated
INSERT OrderDetails (OrderID, ItemID, Quantity, Price)
VALUES (3, 2, 3, 75000.00), 
(5, 27, 2, 40000.00)
-- test case 2 -> TotalAmount of the order with OrderID = 6 will be updated
delete from OrderDetails where OrderID = 3 and ItemID = 2
SELECT * from OrderDetails

