@echo off
title DRIVORA - Android APK Installer
echo ======================================================================
echo   Installing DRIVORA APK on connected Android Device...
echo ======================================================================
set ADB="C:\Users\LEGION\AppData\Local\Android\Sdk\platform-tools\adb.exe"

if not exist %ADB% (
    echo [ERROR] ADB not found at %ADB%
    pause
    exit /b
)

echo Checking for connected Android devices or emulators...
%ADB% devices

echo.
echo Installing Drivora-debug.apk...
%ADB% install -r "%~dp0Drivora-debug.apk"

if %errorlevel% equ 0 (
    echo.
    echo Forwarding port 8080 over USB for backend access...
    %ADB% reverse tcp:8080 tcp:8080
    echo [SUCCESS] DRIVORA installed successfully! Launching app...
    %ADB% shell am start -n com.velocity.rentals/.MainActivity
) else (
    echo.
    echo [NOTE] No device was detected. Make sure your Android phone is connected via USB with 'USB Debugging' enabled in Developer Options.
)

echo.
pause
