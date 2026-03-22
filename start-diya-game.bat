@echo off
title Diya's Reading Game - Server
color 0A
echo.
echo  =============================================
echo   Diya's Reading Adventure - Game Server
echo  =============================================
echo.
echo  Open on any device on your Wi-Fi:
echo.
echo    http://192.168.1.59:8080/diya-reading-game.html
echo.
echo  Press Ctrl+C to stop the server.
echo  =============================================
echo.

:: Add firewall rule silently (only works if run as admin)
netsh advfirewall firewall show rule name="Diya Reading Game" >nul 2>&1
if errorlevel 1 (
    netsh advfirewall firewall add rule name="Diya Reading Game" dir=in action=allow protocol=TCP localport=8080 >nul 2>&1
)

C:/Users/shash/AppData/Local/Programs/Python/Python312-arm64/python.exe -m http.server 8080 --bind 0.0.0.0 --directory "C:/Workspace/Code"

pause
