SELECT g.GuestID, G.FirstName, G.LastName, B.BookingID, B.BookingDate, S.ServiceName, S.Category, BS.ServiceDate
 FROM Guest G left JOIN Booking B ON B.GuestID = G.GuestID
 LEFT JOIN BookingService BS ON BS.BookingID = B.BookingID
  LEFT JOIN Service S ON S.ServiceID = BS.ServiceID
  WHERE G.Nationality = 'JAPANESE'
  ORDER BY S.ServiceName