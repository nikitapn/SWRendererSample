@echo off
REM ============================================
REM Android Emulator Cold Boot Script
REM ============================================

SETLOCAL

REM Set Android SDK path (adjust if your SDK is in a different location)
SET ANDROID_SDK=C:\Users\nikita\AppData\Local\Android\Sdk

REM Set paths for emulator and tools
SET EMULATOR_PATH=%ANDROID_SDK%\emulator
SET ADB_PATH=%ANDROID_SDK%\platform-tools

REM Add to PATH temporarily
SET PATH=%EMULATOR_PATH%;%ADB_PATH%;%PATH%

echo.
echo ============================================
echo Android Emulator Cold Boot
echo ============================================
echo.

REM Check if emulator exists
if not exist "%EMULATOR_PATH%\emulator.exe" (
    echo ERROR: Emulator not found at %EMULATOR_PATH%
    echo Please check your Android SDK installation.
    pause
    exit /b 1
)

REM List available AVDs
echo Available AVDs:
echo ----------------------------------------
"%EMULATOR_PATH%\emulator.exe" -list-avds
echo ----------------------------------------
echo.

REM Prompt for AVD name or use default
SET /P AVD_NAME="Enter AVD name (or press Enter to use first available): "

REM If no name provided, get the first AVD
if "%AVD_NAME%"=="" (
    for /f "delims=" %%i in ('"%EMULATOR_PATH%\emulator.exe" -list-avds') do (
        SET AVD_NAME=%%i
        goto :found_avd
    )
    :found_avd
    if "%AVD_NAME%"=="" (
        echo ERROR: No AVDs found. Please create one in Android Studio.
        pause
        exit /b 1
    )
    echo Using AVD: %AVD_NAME%
)

echo.
echo Starting emulator with COLD BOOT: %AVD_NAME%
echo This will erase all data and start fresh...
echo.
echo Press Ctrl+C to cancel, or
pause

REM Start emulator with cold boot
echo.
echo Launching emulator...
"%EMULATOR_PATH%\emulator.exe" -avd "%AVD_NAME%" -no-snapshot-load -wipe-data

REM If emulator exits, show message
echo.
echo Emulator closed.
pause
