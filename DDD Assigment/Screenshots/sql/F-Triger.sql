CREATE TRIGGER AfterFuelPurchaseUpdateStock
ON FuelPurchase
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    -- Update the fuel stock in the Fuel table
    UPDATE f
    SET f.Quantity = f.Quantity - i.Quantity
    FROM Fuel AS f
    INNER JOIN inserted AS i ON f.FuelID = i.FuelID;

    PRINT 'Fuel Level Updated...!';

    -- Show updated fuel details
    SELECT f.*
    FROM Fuel AS f
    INNER JOIN inserted AS i ON f.FuelID = i.FuelID;
END;



INSERT INTO FuelPurchase (CustomerID, FuelID, VehicleID, Quantity, TotalCost, PurchaseDate, PurchaseTime)
VALUES (1, 1, 1, 10.00, 13.50, '2023-10-10', '12:00:00');
