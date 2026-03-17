# Start_Spark.ps1

$env:JAVA_HOME = "D:\sharvinspotify\jdk11\jdk-11.0.20+8"
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"

$env:SPARK_HOME = "D:\sharvinspotify\spark\spark-3.5.1-bin-hadoop3"
$env:PATH = "$env:SPARK_HOME\bin;$env:PATH"

Set-Location "D:\sharvinspotify"

& "$env:SPARK_HOME\bin\spark-submit.cmd" `
 --master local[2] `
 --packages org.apache.spark:spark-sql-kafka-0-10_2.12:3.5.1 `
 "D:\sharvinspotify\src\spark\spark_stream.py"
