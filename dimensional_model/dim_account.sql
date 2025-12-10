CREATE TABLE DimAccount (
    AccountSK INT IDENTITY(1,1) PRIMARY KEY,
    AccountID VARCHAR(50),
    CustomerID VARCHAR(50),
    AccountType VARCHAR(50),
    BranchID VARCHAR(50),
    OpenDate DATE,
    CloseDate DATE,
    Status VARCHAR(50),
    EffectiveFrom DATETIME DEFAULT GETDATE(),
    EffectiveTo DATETIME,
    IsCurrent BIT DEFAULT 1
);
