/* ==============================================================
   QUERY TYPE: Simple SELECT with WHERE clause
   DESCRIPTION: Selects all active employees, showing their ID, name,
                email, and role.
============================================================== */
SELECT EmployeeID, FirstName, LastName, Email, Type
FROM Employee
WHERE Status = 'Active';

/* ==============================================================
   QUERY TYPE: JOIN
   DESCRIPTION: Joins Customer, Vehicle, and FuelPurchase tables to
                show details of each fuel purchase, including customer
                and vehicle information.
============================================================== */
SELECT 
    c.FirstName, c.LastName, 
    v.PlateNumber, v.Type AS VehicleType, 
    f.Type AS FuelType, 
    fp.Quantity, fp.TotalCost, fp.PurchaseDate
FROM Customer c
JOIN Vehicle v ON c.CustomerID = v.CustomerID
JOIN FuelPurchase fp ON v.VehicleID = fp.VehicleID
JOIN Fuel f ON fp.FuelID = f.FuelID
ORDER BY fp.PurchaseDate DESC;

/* ==============================================================
   QUERY TYPE: Aggregation
   DESCRIPTION: Calculates total revenue, average quantity, number of
                purchases, and highest/lowest purchase costs from the
                FuelPurchase table.
============================================================== */
SELECT 
    SUM(TotalCost) AS TotalRevenue,
    AVG(Quantity) AS AverageQuantity,
    COUNT(FuelPurchaseID) AS NumberOfPurchases,
    MAX(TotalCost) AS HighestPurchase,
    MIN(TotalCost) AS LowestPurchase
FROM FuelPurchase;

/* ==============================================================
   QUERY TYPE: GROUP BY / HAVING
   DESCRIPTION: Groups customers by their total spending on fuel and
                shows only those who have spent more than $50 in total.
============================================================== */
SELECT 
    c.CustomerID,
    c.FirstName,
    c.LastName,
    SUM(fp.TotalCost) AS TotalSpent,
    COUNT(fp.FuelPurchaseID) AS NumberOfPurchases
FROM Customer c
JOIN FuelPurchase fp ON c.CustomerID = fp.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName
HAVING SUM(fp.TotalCost) > 50
ORDER BY TotalSpent DESC;

/* ==============================================================
   QUERY TYPE: Subquery
   DESCRIPTION: Finds employees who have replied to at least one
                complaint and counts the number of replies for each.
============================================================== */
SELECT 
    ServiceID,
    Type,
    Description,
    Cost
FROM
    Service
WHERE
    Cost > (SELECT AVG(Cost) FROM Service);
/* ==============================================================
   QUERY TYPE: Complex JOIN with Multiple Tables
   DESCRIPTION: Shows detailed information for service bookings that
                are either 'Confirmed' or 'In Progress', joining all
                related tables.
============================================================== */
SELECT 
    sb.BookingID,
    c.FirstName + ' ' + c.LastName AS CustomerName,
    v.PlateNumber,
    v.Type AS VehicleType,
    s.Type AS ServiceType,
    s.Description,
    e.FirstName + ' ' + e.LastName AS StaffName,
    sb.BookingDate,
    sb.BookingTime,
    sb.TotalCost,
    sb.Status
FROM ServiceBooking sb
JOIN Customer c ON sb.CustomerID = c.CustomerID
JOIN Vehicle v ON sb.VehicleID = v.VehicleID
JOIN Service s ON sb.ServiceID = s.ServiceID
LEFT JOIN Employee e ON sb.StaffID = e.EmployeeID
WHERE sb.Status IN ('Confirmed', 'In Progress')
ORDER BY sb.BookingDate, sb.BookingTime;
