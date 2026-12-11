-----------------------------------------------------
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY IDENTITY(1,1),
    FirstName VARCHAR(100),
    LastName VARCHAR(100),
    DateOfBirth DATE,
    Salary DECIMAL(10,2),
    Status VARCHAR(50),
    HireDate DATE,
    AddressNo VARCHAR(50),
    AddressLane VARCHAR(100),
    AddressArea VARCHAR(100),
    Email VARCHAR(100) UNIQUE,
    SkillSet VARCHAR(255),
    Role VARCHAR(100),
    Shift VARCHAR(50),
    Password VARCHAR(255),
    Type VARCHAR(50) -- Admin | Refuel Cashier | Service Center Staff
);


-----------------------------------------------------
-- Customer
-----------------------------------------------------
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    Email VARCHAR(50),
    FirstName VARCHAR(100),
    LastName VARCHAR(100),
    Password VARCHAR(255),
    AddressNo VARCHAR(50),
    AddressLane VARCHAR(100),
    AddressArea VARCHAR(100)
);


-----------------------------------------------------
-- Vehicle
-----------------------------------------------------
CREATE TABLE Vehicle (
    VehicleID INT PRIMARY KEY IDENTITY(1,1),
    PlateNumber VARCHAR(15) UNIQUE,
    Type VARCHAR(15),
    Model VARCHAR(20),
    Color VARCHAR(20),
    CustomerID INT,
    RegistrationDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);


-----------------------------------------------------
-- Service
-----------------------------------------------------
CREATE TABLE Service (
    ServiceID INT PRIMARY KEY IDENTITY(1,1),
    Type VARCHAR(100),
    Description VARCHAR(200),
    Cost DECIMAL(10,2)
);


-----------------------------------------------------
-- Fuel
-----------------------------------------------------
CREATE TABLE Fuel (
    FuelID INT PRIMARY KEY IDENTITY(1,1),
    Type VARCHAR(50),
    Quantity DECIMAL(10,2),
    CostPerLiter DECIMAL(10,2)
);


-----------------------------------------------------
-- Fuel Supplier
-----------------------------------------------------
CREATE TABLE FuelSupplier (
    SupplierID INT PRIMARY KEY IDENTITY(1,1),
    Name VARCHAR(100),
    PhoneNumber VARCHAR(20)
);


-----------------------------------------------------
-- Complaint
-----------------------------------------------------
CREATE TABLE Complaint (
    ComplaintID INT PRIMARY KEY IDENTITY(1,1),
    CustomerID INT,
    Title VARCHAR(150),
    Description TEXT,
    Status VARCHAR(50),
    CreatedDate DATE,
    CreatedTime TIME,
    UpdatedDate DATE,
    UpdateTime Time,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);



-----------------------------------------------------
-- Reply Complaint
-----------------------------------------------------
CREATE TABLE ReplyComplaint (
    ReplyComplaintID INT PRIMARY KEY IDENTITY(1,1),
    StaffID INT,
    ComplaintID INT,
    Title VARCHAR(150),
    Description TEXT,
    CreatedDate DATE,
    CreatedTime TIME,
    UpdatedDate DATE,
    UpdateTime Time,
    Status VARCHAR(50),
    FOREIGN KEY (ComplaintID) REFERENCES Complaint(ComplaintID),
    FOREIGN KEY (StaffID) REFERENCES Employee(EmployeeID)
);

-----------------------------------------------------
-- Feedback
-----------------------------------------------------
CREATE TABLE Feedback (
    FeedbackID INT PRIMARY KEY IDENTITY(1,1),
    Rate INT CHECK (Rate BETWEEN 1 AND 5),
    Message TEXT,
    CreatedDate DATE,
    CreatedTime DATE,
    CustomerID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);


-----------------------------------------------------
-- Employee Phone Numbers
-----------------------------------------------------
CREATE TABLE EmployeePhoneNumber (
    EmployeeID INT,
    PhoneNumber VARCHAR(20),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
    PRIMARY KEY (EmployeeID, PhoneNumber)
);


-----------------------------------------------------
-- Customer Phone Numbers
-----------------------------------------------------
CREATE TABLE CustomerPhoneNumber (
    CustomerID INT,
    PhoneNumber VARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    PRIMARY KEY (CustomerID, PhoneNumber)
);


-----------------------------------------------------
-- Fuel Purchase (Customer–Fuel)
-----------------------------------------------------
CREATE TABLE FuelPurchase (
    FuelPurchaseID INT PRIMARY KEY IDENTITY(1,1),
    CustomerID INT,
    FuelID INT,
    VehicleID INT,
    Quantity DECIMAL(10,2),
    TotalCost DECIMAL(10,2),
    PurchaseDate DATE,
    PurchaseTime TIME,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (FuelID) REFERENCES Fuel(FuelID),
    FOREIGN KEY (VehicleID) REFERENCES Vehicle(VehicleID)
);


-----------------------------------------------------
-- Fuel Supply (Supplier–Fuel)
-----------------------------------------------------
CREATE TABLE FuelSupply (
    SupplierID INT,
    FuelID INT,
    Quantity DECIMAL(10, 2),
    SupplyDate DATE,
    SupplyTime TIME,
    PRIMARY KEY (SupplierID, FuelID),
    FOREIGN KEY (SupplierID) REFERENCES FuelSupplier(SupplierID),
    FOREIGN KEY (FuelID) REFERENCES Fuel(FuelID)
);


-----------------------------------------------------
-- Booking (Customer–Service–Vehicle–Employee)
-----------------------------------------------------
CREATE TABLE ServiceBooking (
    BookingID INT PRIMARY KEY IDENTITY(1,1),
    CustomerID INT,
    VehicleID INT,
    ServiceID INT,
    StaffID INT NULL,
    BookingDate DATE,
    BookingTime TIME,
    TotalCost DECIMAL(10, 2),
    Status VARCHAR(50),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (VehicleID) REFERENCES Vehicle(VehicleID),
    FOREIGN KEY (ServiceID) REFERENCES Service(ServiceID),
    FOREIGN KEY (StaffID) REFERENCES Employee(EmployeeID)
);
