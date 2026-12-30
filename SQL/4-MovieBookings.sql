



-->a)
SELECT * FROM MovieBookings
WHERE Status='Confirmed' AND 
Genre IN ('Action', 'Thriller')
AND (Tickets BETWEEN 2 AND 5)
AND TicketPrice>200 AND PaymentMode!='Cash';


--> b)
SELECT MovieName, Tickets, TicketPrice, (Tickets*TicketPrice) AS Total_Amount
FROM MovieBookings
WHERE Status='Confirmed'
ORDER BY Tickets*TicketPrice DESC
LIMIT 3;

--> C)
SELECT SUM(Tickets), SUM(Tickets*TicketPrice), MAX(TicketPrice), MIN(TicketPrice),
       AVG(TicketPrice) FROM MovieBookings
WHERE Status='Confirmed' AND PaymentMode!='Cash';

-->d)
SELECT * FROM MovieBookings
WHERE (MovieName LIKE '%a%' OR MovieName LIKE'A%')
OR (MoviName lIKE '___') 
AND Rating IS NOT NULL
AND Genre!='Romance'
ORDER BY Rating DESC;

-->E)
UPDATE MovieBookings SET TicketPrice = TicketPrice - ((20/100)*TicketPrice)
WHERE Status='Confirmed' AND Tickets>=4
AND PaymentMode='UPI'
AND Rating>4.5;

--> f)
INSERT INTO MovieBookings(BookindID, MovieName, Genre, Ticckets, TicketPrice, PaymentMode, Status, Rating)
VALUES (411,'Amaran', 'Action', 3, 280, 'UPI', 'Pending', NULL)

SELECT * FROM MovieBookings
WHERE Status='Pending'
AND Tickets*TicketPrice>500;
