@echo off
cd /d %~dp0

title Install

echo ========================================
echo   Meow Woof Nebula - npm install
echo ========================================
echo.
echo Installing dependencies...
echo.
npm install --registry=https://registry.npmmirror.com

if errorlevel 1 (
    echo.
    echo Install failed.
    echo Check: does "node --version" work?
    echo If not, download from https://nodejs.org
    pause
    exit /b 1
)

echo.
echo Done. Double-click start.bat to run.
echo.
pause
