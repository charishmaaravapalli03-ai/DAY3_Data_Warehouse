from delta.tables import DeltaTable

def merge_into_delta(spark, target_path, source_df, key):
    target = DeltaTable.forPath(spark, target_path)
    (
        target.alias("t")
        .merge(source_df.alias("s"), f"t.{key} = s.{key}")
        .whenMatchedUpdateAll()
        .whenNotMatchedInsertAll()
        .execute()
    )
