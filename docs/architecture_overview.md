Day 3 Data Warehouse Architecture:
- Silver layer used as input.
- PySpark transforms and loads Star Schema.
- Azure SQL/Synapse stores Dim & Fact tables.
- Timer-trigger Azure Functions refresh target datasets daily.
