@echo off
cd /d %~dp0
title Build Zip

set OUTPUT_DIR=%~dp0out
set OUTPUT_ZIP=%OUTPUT_DIR%\meow-woof-nebula-share.zip

if not exist "%OUTPUT_DIR%" mkdir "%OUTPUT_DIR%"

echo ========================================
echo   Build zip for sharing
echo ========================================
echo.
echo Source: %~dp0
echo Target: %OUTPUT_ZIP%
echo.
echo Creating zip (this may take a minute)...
echo.

powershell -ExecutionPolicy Bypass -File "%~dp0scripts\build-zip.ps1" -SourceDir "%~dp0." -OutputZip "%OUTPUT_ZIP%"

if errorlevel 1 (
    echo.
    echo ERROR: Failed to create zip.
    pause
    exit /b 1
)

for %%I in ("%OUTPUT_ZIP%") do set SZ=%%~zI
if "%SZ%"=="" set SZ=0
set /a MB=%SZ% / 1024 / 1024

echo.
echo ========================================
echo  DONE!
echo  Size: %MB% MB
echo  Path: %OUTPUT_ZIP%
echo.
echo  Send this zip to friends via WeChat.
echo  Friend needs: Node.js, unzip, start.bat
echo ========================================
echo.
pause
