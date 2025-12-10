from pyspark.sql import SparkSession
from pyspark.sql.functions import current_timestamp
from delta.tables import DeltaTable

spark = SparkSession.builder.appName("DW Load Dimensions").getOrCreate()

silver_customer = spark.read.format("delta").load("/mnt/silver/customer")

customer_df = silver_customer.select(
    "CustomerID", "FullName", "Gender", "DOB",
    "Phone", "Email", "Address"
).withColumn("LoadDate", current_timestamp())

customer_df.write.mode("overwrite").format("delta").save("/mnt/dw/dim_customer")
