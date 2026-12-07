@echo off
title DRIVORA - Premium Self-Drive Car Rental
echo ======================================================================
echo   Starting DRIVORA Web Preview...
echo   Opening in your default browser at http://localhost:8080
echo ======================================================================
cd /d "%~dp0stitch_smart_car_rental_app"
start "" http://localhost:8080
python -m http.server 8080
if %errorlevel% neq 0 (
    echo Python server failed, opening HTML file directly...
    start "" "%~dp0stitch_smart_car_rental_app\index.html"
)
pause
