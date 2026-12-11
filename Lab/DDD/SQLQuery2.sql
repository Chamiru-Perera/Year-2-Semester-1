Select * 
from Customer

select * 
from ServiceBooking

select sum(TotalCost) as sum
from ServiceBooking
group by VehicleID
having sum(TotalCost) > 1
order by VehicleID desc

select * 
from Fuel

select *
from FuelPurchase

select f.Quantity,
f.Type,
s.TotalCost,
s.PurchaseDate
from Fuel f join FuelPurchase s 
	on f.FuelID = S.FuelID

