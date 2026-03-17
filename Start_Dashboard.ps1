# Start_Dashboard.ps1

$env:JAVA_HOME = "D:\sharvinspotify\jdk11\jdk-11.0.20+8"
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"

Set-Location "D:\sharvinspotify\src\dashboard"

D:\Sharvin\python.exe -m streamlit run app.py
