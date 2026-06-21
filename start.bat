@echo off
setlocal EnableDelayedExpansion
title Scholar Nexus 2.0 - Server Manager
color 0B

:MENU
cls
echo.
echo  ========================================
echo    SCHOLAR NEXUS 2.0 - Server Manager
echo  ========================================
echo.
echo    [1] Start Server + Open Brave
echo    [2] Stop Server
echo    [3] Exit
echo.
choice /C 123 /N /M "  Select an option (1/2/3): "

if errorlevel 3 goto EXIT
if errorlevel 2 goto STOP
if errorlevel 1 goto START

:START
echo.
echo  [..] Killing any existing server on port 8081...
for /f "tokens=5" %%a in ('netstat -aon 2^>nul ^| findstr ":8081 " ^| findstr "LISTENING"') do (
    taskkill /PID %%a /F >nul 2>&1
    echo       Killed PID %%a
)
timeout /t 1 /nobreak >nul
echo  [OK] Port 8081 cleared.
echo.
echo  [..] Launching server...
start "SN-Server" /MIN cmd /k "cd /d "%~dp0" && python -m http.server 8081"
echo  [OK] Server started in background (minimized window).
echo.
timeout /t 2 /nobreak >nul
echo  [..] Opening Brave Browser...
start "" "C:\Program Files\BraveSoftware\Brave-Browser\Application\brave.exe" "http://localhost:8081/index.html"
echo  [OK] Done! Browser launched.
echo.
echo  Press any key to return to menu...
pause >nul
goto MENU

:STOP
echo.
echo  [..] Looking for server on port 8081...
set "killed=0"
for /f "tokens=5" %%a in ('netstat -aon 2^>nul ^| findstr ":8081 " ^| findstr "LISTENING"') do (
    taskkill /PID %%a /F >nul 2>&1
    echo  [OK] Killed process PID: %%a
    set "killed=1"
)
if "!killed!"=="0" (
    echo  [--] No server found on port 8081.
) else (
    echo  [OK] Server stopped.
)
echo.
echo  Press any key to return to menu...
pause >nul
goto MENU

:EXIT
cls
echo.
echo  Goodbye!
echo.
timeout /t 1 /nobreak >nul
exit /b
