CREATE or ALTER TRIGGER trg_PreventRoomOverbooking
on BookingDetail
INSTEAD of INSERT
AS
BEGIN
INSERT into BookingDetail(BookingID, RoomID, PricePerNight, NumNights)
select i.BookingID,
i.RoomID,
i.PricePerNight,
DATEDIFF(day, b.CheckInDate, b.CheckOutDate)
from inserted i
JOIN Booking b on i.BookingID = b.BookingID

WHERE 
not EXISTS (
    select 1
    from BookingDetail bd
    WHERE bd.BookingID = i.BookingID
    AND bd.RoomID = i.RoomID
)

and Not Exists (
    Select 1 
    from BookingDetail bd
    join Booking b2 on b2.BookingID = bd.BookingID
    WHERE b2.[Status] <> 'Cancelled'
    and bd.RoomID = i.RoomID
    and b2.BookingID <> i.BookingID
    and b2.CheckOutDate > b.CheckInDate
    and b2.CheckInDate < b.CheckOutDate
)
END

INSERT BookingDetail(BookingID, RoomID, PricePerNight, NumNights)
VALUES (150,50,50,1), -- invalid bookingID and RoomID
(1,1,88,1), -- room already in the booking
(19,3,80, 4), -- overlap checkInDate and CheckOutDate with another booking
(2,1,88,4) -- valid insert data

DELETE FROM BookingDetail
WHERE (BookingID = 19 AND RoomID = 3)
   OR (BookingID = 2 AND RoomID = 1);
go


CREATE OR ALTER TRIGGER trg_PreventRoomOverbooking
ON BookingDetail
INSTEAD OF INSERT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO BookingDetail (BookingID, RoomID, NumNights)
    SELECT
        i.BookingID,
        i.RoomID,
        DATEDIFF(DAY, b.CheckinDate, b.CheckOutDate)
    FROM inserted i
    JOIN Booking b
        ON i.BookingID = b.BookingID
    JOIN Room r
        ON i.RoomID = r.RoomID
    WHERE
        -- Không được trùng RoomID trong cùng Booking
        NOT EXISTS (
            SELECT 1
            FROM BookingDetail bd
            WHERE bd.BookingID = i.BookingID
              AND bd.RoomID = i.RoomID
        )

        -- Không được trùng phòng trong cùng INSERT
        AND NOT EXISTS (
            SELECT 1
            FROM inserted i2
            WHERE i2.BookingID = i.BookingID
              AND i2.RoomID = i.RoomID
            GROUP BY i2.BookingID, i2.RoomID
            HAVING COUNT(*) > 1
        )

        -- Không được trùng phòng với booking khác có thời gian giao nhau
        AND NOT EXISTS (
            SELECT 1
            FROM BookingDetail bd
            JOIN Booking b2
                ON bd.BookingID = b2.BookingID
            WHERE bd.RoomID = i.RoomID
              AND bd.BookingID <> i.BookingID
              AND b2.Status <> 'Cancelled'
              AND b2.CheckinDate < b.CheckOutDate
              AND b2.CheckOutDate > b.CheckinDate
        )

        -- Kiểm tra xung đột giữa các dòng trong cùng INSERT
        AND NOT EXISTS (
            SELECT 1
            FROM inserted i2
            JOIN Booking b2
                ON i2.BookingID = b2.BookingID
            WHERE i2.RoomID = i.RoomID
              AND i2.BookingID <> i.BookingID
              AND b2.Status <> 'Cancelled'
              AND b2.CheckinDate < b.CheckOutDate
              AND b2.CheckOutDate > b.CheckinDate
        );
END;