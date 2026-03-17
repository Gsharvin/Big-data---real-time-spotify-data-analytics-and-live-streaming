# StartAll.ps1  — launches Zookeeper, Kafka, Spark, Producer, Dashboard in separate PowerShell windows

# ---- Fixed paths (confirmed) ----
$env:JAVA_HOME        = "D:\sharvinspotify\jdk11\jdk-11.0.20+8"
$env:SPARK_HOME       = "D:\sharvinspotify\spark\spark-3.5.1-bin-hadoop3"
$env:KAFKA_HOME       = "D:\sharvinspotify\kafka"
$env:PYSPARK_PYTHON   = "D:\Sharvin\python.exe"

# Put Java & Spark bin first to avoid PATH conflicts
$env:PATH = "$env:JAVA_HOME\bin;$env:SPARK_HOME\bin;$env:PATH"

function Start-PSWindow {
    param(
        [string]$Title,
        [string]$WorkingDir,
        [string]$Command
    )
    Start-Process powershell `
        -ArgumentList @("-NoExit","-Command","Set-Location `"$WorkingDir`"; $Command") `
        -WindowStyle Normal `
        -WorkingDirectory $WorkingDir `
        -Verb RunAs `
        -PassThru | Out-Null
}

Write-Host "Starting Zookeeper window..."
Start-PSWindow -Title "Zookeeper" -WorkingDir $env:KAFKA_HOME -Command ".\bin\windows\zookeeper-server-start.bat .\config\zookeeper.properties"
Start-Sleep -Seconds 6

Write-Host "Starting Kafka broker window..."
Start-PSWindow -Title "Kafka" -WorkingDir $env:KAFKA_HOME -Command ".\bin\windows\kafka-server-start.bat .\config\server.properties"
Start-Sleep -Seconds 6

# Optional: create topic if it doesn't exist (runs in this controller window)
Write-Host "Ensuring Kafka topic 'spotify_stream' exists..."
& "$env:KAFKA_HOME\bin\windows\kafka-topics.bat" --bootstrap-server localhost:9092 --topic spotify_stream --create --if-not-exists --partitions 1 --replication-factor 1 | Out-Host
Start-Sleep -Seconds 2

Write-Host "Starting Spark Streaming window..."
$SparkCmd = "`"$env:SPARK_HOME\bin\spark-submit.cmd`" --master local[2] --packages org.apache.spark:spark-sql-kafka-0-10_2.12:3.5.1 `"`"D:\sharvinspotify\src\spark\spark_stream.py`"`""
Start-PSWindow -Title "Spark" -WorkingDir "D:\sharvinspotify" -Command $SparkCmd
Start-Sleep -Seconds 4

Write-Host "Starting Producer window..."
Start-PSWindow -Title "Producer" -WorkingDir "D:\sharvinspotify\src\producer" -Command "`"D:\Sharvin\python.exe`" producer.py"
Start-Sleep -Seconds 3

Write-Host "Starting Dashboard window (default browser will open)..."
Start-PSWindow -Title "Dashboard" -WorkingDir "D:\sharvinspotify\src\dashboard" -Command "`"D:\Sharvin\python.exe`" -m streamlit run app.py"

Write-Host ""
Write-Host "All components launched. Keep all opened windows running."
Write-Host "Order: Zookeeper -> Kafka -> Spark -> Producer -> Dashboard"
