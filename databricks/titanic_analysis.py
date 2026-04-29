from pyspark.sql import SparkSession
import pandas as pd

# Initialize Spark
spark = SparkSession.builder.appName("TitanicAnalysis").getOrCreate()

# Load Titanic data from URL
url = "https://raw.githubusercontent.com/datasciencedojo/datasets/master/titanic.csv"
df = spark.createDataFrame(pd.read_csv(url))

# Show first 10 rows
df.show(10)

# Survival rate by passenger class
print("Survival rate by passenger class:")
df.groupBy("Pclass").avg("Survived").orderBy("Pclass").show()

# Passenger count by gender
print("Passenger count by gender:")
df.groupBy("Sex").count().show()

# Filter survivors only
survivors = df.filter(df.Survived == 1)
print(f"Total survivors: {survivors.count()}")
