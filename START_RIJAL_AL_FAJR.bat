@echo off
title RIJAL AL FAJR - Smart Management ^& Creative Studio
cd /d "%~dp0"

set "JDK_BIN=C:\Program Files\Eclipse Adoptium\jdk-21.0.13.10002-hotspot\bin"
if exist "%JDK_BIN%\java.exe" set "PATH=%JDK_BIN%;%PATH%"

echo ============================================================================
echo   RIJAL AL FAJR - SMART MANAGEMENT ^& CREATIVE STUDIO
echo   Jama Masjid Gada Baig
echo ============================================================================
echo.

netstat -ano | findstr ":8080 " | findstr "LISTENING" >nul
if %errorlevel%==0 (
    echo Server is already running on port 8080. Opening browser...
    start "" "http://localhost:8080"
    goto :eof
)

if exist "data\rijal_al_fajr_db.lock.db" del /f /q "data\rijal_al_fajr_db.lock.db" >nul 2>&1

echo Starting server... Your browser will open http://localhost:8080 automatically.
echo Keep this window open while using the tool. Press Ctrl+C to stop.
echo.

powershell -NoProfile -Command "Start-Process powershell -WindowStyle Hidden -ArgumentList '-NoProfile -Command \"for($i=0;$i -lt 45;$i++){Start-Sleep 2;try{if((Invoke-WebRequest -Uri http://localhost:8080/api/public/namaz-timings -UseBasicParsing -TimeoutSec 2).StatusCode -eq 200){Start-Process http://localhost:8080;break}}catch{}}\"'"

java -jar "%~dp0target\rijal-al-fajr-studio-1.0.0.jar" --spring.profiles.active=local
pause
