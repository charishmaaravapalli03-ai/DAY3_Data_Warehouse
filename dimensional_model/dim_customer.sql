CREATE TABLE DimCustomer (
    CustomerID INT PRIMARY KEY,
    FullName NVARCHAR(200),
    Gender NVARCHAR(10),
    DOB DATE,
    Phone NVARCHAR(20),
    Email NVARCHAR(200),
    Address NVARCHAR(500),
    StartDate DATETIME,
    EndDate DATETIME,
    IsCurrent BIT,
    LoadDate DATETIME
);
