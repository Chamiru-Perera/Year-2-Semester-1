select c.CustomerID,
c.FirstName,
s.TotalCost,
s.Status
from Customer c right join ServiceBooking s 
	on c.CustomerID = S.CustomerID
