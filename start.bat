@echo off
cd /d %~dp0

title Meow Woof Nebula

if not exist "node_modules" (
    echo Dependencies not found.
    echo Run install.bat first.
    pause
    exit /b 1
)

if not exist "backend\data" mkdir backend\data

echo ========================================
echo   Starting server...
echo   Open http://localhost:3000
echo   Press Ctrl+C to stop
echo ========================================
echo.

npx tsx server.ts

echo.
echo Server stopped.
pause
