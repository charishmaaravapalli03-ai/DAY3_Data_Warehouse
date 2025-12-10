CREATE TABLE DimBranch (
    BranchSK INT IDENTITY(1,1) PRIMARY KEY,
    BranchID VARCHAR(50),
    BranchName VARCHAR(100),
    City VARCHAR(100),
    State VARCHAR(100),
    Country VARCHAR(100),
    Manager VARCHAR(100)
);
