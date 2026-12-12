@echo off
title RIJAL AL FAJR - MySQL 8.0 Mode
cd /d "%~dp0"

set "JDK_BIN=C:\Program Files\Eclipse Adoptium\jdk-21.0.13.10002-hotspot\bin"
if exist "%JDK_BIN%\java.exe" set "PATH=%JDK_BIN%;%PATH%"

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0run-mysql.ps1"
pause
