CREATE TABLE FactTransactions (
    TransactionSK INT IDENTITY(1,1) PRIMARY KEY,
    TransactionID VARCHAR(50),
    CustomerSK INT,
    AccountSK INT,
    BranchSK INT,
    DateSK INT,
    Amount DECIMAL(18,2),
    TransactionType VARCHAR(50),
    Channel VARCHAR(50),
    Status VARCHAR(50),

    FOREIGN KEY (CustomerSK) REFERENCES DimCustomer(CustomerSK),
    FOREIGN KEY (AccountSK) REFERENCES DimAccount(AccountSK),
    FOREIGN KEY (BranchSK) REFERENCES DimBranch(BranchSK),
    FOREIGN KEY (DateSK) REFERENCES DimDate(DateSK)
);
