@echo off
setlocal enabledelayedexpansion
title DRIVORA - MongoDB + Flask Backend Server
echo ======================================================================
echo   Starting DRIVORA Backend...
echo   PC Browser: http://localhost:8080
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /i "IPv4"') do (
    for /f "tokens=1" %%b in ("%%a") do echo   Phone Wi-Fi: http://%%b:8080
)
echo ======================================================================

cd /d "%~dp0"

findstr /b /i "MONGO_URI=mongodb+srv://" "backend\.env" >nul 2>&1
if not errorlevel 1 (
    echo Using MongoDB Atlas Cloud from backend\.env
    goto :start_backend
)

echo Using Local MongoDB: mongodb://localhost:27017/drivora
netstat -ano | findstr ":27017 " | findstr "LISTENING" >nul
if not errorlevel 1 goto :start_backend

net start MongoDB >nul 2>&1
netstat -ano | findstr ":27017 " | findstr "LISTENING" >nul
if not errorlevel 1 goto :start_backend

set "MONGOD_EXE="
for /f "delims=" %%f in ('dir /b /s "C:\Users\LEGION\mongodb\mongod.exe" 2^>nul') do set "MONGOD_EXE=%%f"
if not defined MONGOD_EXE (
    for /f "delims=" %%f in ('dir /b /s "C:\Program Files\MongoDB\Server\mongod.exe" 2^>nul') do set "MONGOD_EXE=%%f"
)

if not defined MONGOD_EXE (
    echo [ERROR] Could not find mongod.exe locally. Please install MongoDB or check C:\Users\LEGION\mongodb.
    pause
    exit /b 1
)

if not exist "C:\Users\LEGION\mongodb\data" mkdir "C:\Users\LEGION\mongodb\data"
echo Starting local MongoDB server (!MONGOD_EXE!)...
start "DRIVORA MongoDB" /min "!MONGOD_EXE!" --dbpath "C:\Users\LEGION\mongodb\data" --bind_ip 127.0.0.1 --port 27017

for /l %%i in (1,1,10) do (
    timeout /t 1 /nobreak >nul
    netstat -ano | findstr ":27017 " | findstr "LISTENING" >nul
    if not errorlevel 1 goto :start_backend
)

echo [WARNING] MongoDB did not report LISTENING on port 27017 within 10 seconds. Attempting backend startup anyway...

:start_backend
python backend\server.py
pause
