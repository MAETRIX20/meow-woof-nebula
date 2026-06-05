@echo off
cd /d %~dp0

title Convert 3D Model

set BLEND_SRC=D:\modelToUse.blend
set BLEND_DST=%~dp0public\models\modelToUse.blend
set GLB_DST=%~dp0public\models\modelToUse.glb

echo ========================================
echo   Convert .blend to .glb for browser
echo ========================================
echo.

:: Step 1: Copy .blend from D:\ if newer
if exist "%BLEND_SRC%" (
    echo [1/2] Copying model from D:\...
    copy /y "%BLEND_SRC%" "%BLEND_DST%" >nul
    echo   Done: %BLEND_DST%
) else (
    echo [1/2] No model found at %BLEND_SRC%
    echo   Using existing: %BLEND_DST%
)
echo.

:: Step 2: Try Blender conversion
echo [2/2] Converting to .glb...
echo.

where blender >nul 2>&1
if %errorlevel% equ 0 (
    echo Found Blender, converting...
    if exist "scripts\blend_to_glb.py" (
        blender --background "%BLEND_DST%" --python "scripts/blend_to_glb.py"
        if exist "%GLB_DST%" (
            echo.
            echo OK. Model ready at %GLB_DST%
            echo Start the project and click [Star Puppet] to view.
        )
    ) else (
        echo Error: scripts/blend_to_glb.py not found.
    )
) else (
    echo Blender not found. Please do it manually:
    echo.
    echo   1. Open Blender
    echo   2. File - Open: %BLEND_DST%
    echo   3. File - Export - glTF 2.0 (.glb)
    echo   4. Save to: %GLB_DST%
    echo   5. Settings: Format=GLB, +Draco
    echo.
    echo   Download Blender: https://www.blender.org/download/
)

echo.
pause
