from pyspark.sql import SparkSession

spark = SparkSession.builder.getOrCreate()

silver_txn = spark.read.format("delta").load("/mnt/silver/transactions")

fact_txn = silver_txn.select(
    "TransactionID", "CustomerID", "AccountNumber",
    "Amount", "TransactionType", "Timestamp"
)

fact_txn.write.mode("overwrite").format("delta").save("/mnt/dw/fact_transactions")
