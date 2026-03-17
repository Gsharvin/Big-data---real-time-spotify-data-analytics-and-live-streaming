# Start_Producer.ps1

$env:JAVA_HOME = "D:\sharvinspotify\jdk11\jdk-11.0.20+8"
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"

Set-Location "D:\sharvinspotify\src\producer"

D:\Sharvin\python.exe producer.py
