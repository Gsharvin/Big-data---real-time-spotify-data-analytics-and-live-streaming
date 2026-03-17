# Start_Zookeeper.ps1

$env:JAVA_HOME = "D:\sharvinspotify\jdk11\jdk-11.0.20+8"
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"
$env:KAFKA_HOME = "D:\sharvinspotify\kafka\kafka_2.12-3.5.1"

Set-Location "$env:KAFKA_HOME"

Start-Process powershell -ArgumentList "cd `"$env:KAFKA_HOME`"; .\bin\windows\zookeeper-server-start.bat .\config\zookeeper.properties"
