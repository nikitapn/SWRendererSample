@echo off
REM ============================================
REM Android Emulator Cold Boot Script
REM ============================================

SETLOCAL EnableDelayedExpansion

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

REM Create temporary file to store AVDs
set TEMP_AVD_LIST=%TEMP%\avd_list_%RANDOM%.txt
"%EMULATOR_PATH%\emulator.exe" -list-avds > "%TEMP_AVD_LIST%"

REM Display numbered list
set /a COUNT=0
for /f "delims=" %%i in (%TEMP_AVD_LIST%) do (
    set /a COUNT+=1
    echo !COUNT!. %%i
    set AVD_!COUNT!=%%i
)

if %COUNT% EQU 0 (
    echo No AVDs found! Please create one in Android Studio.
    del "%TEMP_AVD_LIST%"
    pause
    exit /b 1
)

echo ----------------------------------------
echo.

REM Prompt for AVD number or use default
SET /P CHOICE="Enter AVD number (1-%COUNT%, or press Enter for #1): "

REM If no choice provided, use the first AVD
if "%CHOICE%"=="" (
    set CHOICE=1
    echo Using AVD #1: !AVD_1!
)

REM Get the AVD name from the choice
set AVD_NAME=!AVD_%CHOICE%!

if "%AVD_NAME%"=="" (
    echo ERROR: Invalid selection
    del "%TEMP_AVD_LIST%"
    pause
    exit /b 1
)

del "%TEMP_AVD_LIST%"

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
