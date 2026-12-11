-----------------------------------------------------
-- Employee
-----------------------------------------------------
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY IDENTITY(1,1),
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    DateOfBirth DATE NOT NULL,
    Salary DECIMAL(10,2) CHECK (Salary >= 0),
    Status VARCHAR(50) CHECK (Status IN ('Active', 'Inactive')),
    HireDate DATE NOT NULL,
    AddressNo VARCHAR(50),
    AddressLane VARCHAR(100),
    AddressArea VARCHAR(100),
    Email VARCHAR(100) UNIQUE CHECK (Email LIKE '%_@_%._%'),
    SkillSet VARCHAR(255),
    Role VARCHAR(100),
    Shift VARCHAR(50),
    Password VARCHAR(255) NOT NULL,
    Type VARCHAR(50) CHECK (Type IN ('Admin', 'Refuel Cashier', 'Service Center Staff', 'Customer Care Officer'))
);


-----------------------------------------------------
-- Customer
-----------------------------------------------------
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    Email VARCHAR(100) UNIQUE CHECK (Email LIKE '%_@_%._%'),
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Password VARCHAR(255) NOT NULL,
    AddressNo VARCHAR(50),
    AddressLane VARCHAR(100),
    AddressArea VARCHAR(100)
);


-----------------------------------------------------
-- Vehicle
-----------------------------------------------------
CREATE TABLE Vehicle (
    VehicleID INT PRIMARY KEY IDENTITY(1,1),
    PlateNumber VARCHAR(15) UNIQUE NOT NULL,
    Type VARCHAR(15),
    Model VARCHAR(20),
    Color VARCHAR(20),
    CustomerID INT NOT NULL,
    RegistrationDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);


-----------------------------------------------------
-- Service
-----------------------------------------------------
CREATE TABLE Service (
    ServiceID INT PRIMARY KEY IDENTITY(1,1),
    Type VARCHAR(100) NOT NULL,
    Description VARCHAR(200),
    Cost DECIMAL(10,2) CHECK (Cost >= 0)
);


-----------------------------------------------------
-- Fuel
-----------------------------------------------------
CREATE TABLE Fuel (
    FuelID INT PRIMARY KEY IDENTITY(1,1),
    Type VARCHAR(50) UNIQUE NOT NULL,
    Quantity DECIMAL(10,2) CHECK (Quantity >= 0),
    CostPerLiter DECIMAL(10,2) CHECK (CostPerLiter > 0)
);


-----------------------------------------------------
-- Fuel Supplier
-----------------------------------------------------
CREATE TABLE FuelSupplier (
    SupplierID INT PRIMARY KEY IDENTITY(1,1),
    Name VARCHAR(100) NOT NULL,
    PhoneNumber VARCHAR(20) UNIQUE NOT NULL
);


-----------------------------------------------------
-- Complaint
-----------------------------------------------------
CREATE TABLE Complaint (
    ComplaintID INT PRIMARY KEY IDENTITY(1,1),
    CustomerID INT NOT NULL,
    Title VARCHAR(150) NOT NULL,
    Description TEXT,
    Status VARCHAR(50) CHECK (Status IN ('Sent', 'Seen')),
    CreatedDate DATE,
    CreatedTime TIME,
    UpdatedDate DATE,
    UpdateTime TIME,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);


-----------------------------------------------------
-- Reply Complaint
-----------------------------------------------------
CREATE TABLE ReplyComplaint (
    ReplyComplaintID INT PRIMARY KEY IDENTITY(1,1),
    StaffID INT NOT NULL,
    ComplaintID INT NOT NULL,
    Title VARCHAR(150),
    Description TEXT,
    CreatedDate DATE,
    CreatedTime TIME,
    UpdatedDate DATE,
    UpdateTime TIME,
    Status VARCHAR(50) CHECK (Status IN ('Sent', 'Seen')),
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
    CreatedTime TIME,
    CustomerID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);


-----------------------------------------------------
-- Employee Phone Numbers
-----------------------------------------------------
CREATE TABLE EmployeePhoneNumber (
    EmployeeID INT,
    PhoneNumber VARCHAR(20),
    PRIMARY KEY (EmployeeID, PhoneNumber),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);


-----------------------------------------------------
-- Customer Phone Numbers
-----------------------------------------------------
CREATE TABLE CustomerPhoneNumber (
    CustomerID INT,
    PhoneNumber VARCHAR(20),
    PRIMARY KEY (CustomerID, PhoneNumber),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);


-----------------------------------------------------
-- Fuel Purchase (Customer–Fuel–Vehicle)
-----------------------------------------------------
CREATE TABLE FuelPurchase (
    FuelPurchaseID INT PRIMARY KEY IDENTITY(1,1),
    CustomerID INT NOT NULL,
    FuelID INT NOT NULL,
    VehicleID INT NOT NULL,
    Quantity DECIMAL(10,2) CHECK (Quantity > 0),
    TotalCost DECIMAL(10,2) CHECK (TotalCost >= 0),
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
    Quantity DECIMAL(10,2) CHECK (Quantity > 0),
    SupplyDate DATE,
    SupplyTime TIME,
    PRIMARY KEY (SupplierID, FuelID),
    FOREIGN KEY (SupplierID) REFERENCES FuelSupplier(SupplierID),
    FOREIGN KEY (FuelID) REFERENCES Fuel(FuelID)
);


-----------------------------------------------------
-- Service Booking (Customer–Service–Vehicle–Employee)
-----------------------------------------------------
CREATE TABLE ServiceBooking (
    BookingID INT PRIMARY KEY IDENTITY(1,1),
    CustomerID INT NOT NULL,
    VehicleID INT NOT NULL,
    ServiceID INT NOT NULL,
    StaffID INT NULL,
    BookingDate DATE,
    BookingTime TIME,
    TotalCost DECIMAL(10,2) CHECK (TotalCost >= 0),
    Status VARCHAR(50) CHECK (Status IN ('Awaiting Confirmation', 'Confirmed', 'In Progress', 'Missed Appointment', 'Awaiting Pickup', 'Completed', 'Reschedule Required', 'Cancelled')),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (VehicleID) REFERENCES Vehicle(VehicleID),
    FOREIGN KEY (ServiceID) REFERENCES Service(ServiceID),
    FOREIGN KEY (StaffID) REFERENCES Employee(EmployeeID)
);
