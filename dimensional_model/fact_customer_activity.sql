CREATE TABLE FactCustomerActivity (
    ActivitySK INT IDENTITY(1,1) PRIMARY KEY,
    CustomerSK INT,
    DateSK INT,
    DeviceType VARCHAR(50),
    LoginChannel VARCHAR(50),
    LoginCount INT,
    FailedLoginCount INT,
    
    FOREIGN KEY (CustomerSK) REFERENCES DimCustomer(CustomerSK),
    FOREIGN KEY (DateSK) REFERENCES DimDate(DateSK)
);
