@echo off
REM ============================================
REM Quick Start Emulator (Normal Boot)
REM For faster startup when emulator was previously running
REM ============================================

SETLOCAL

SET ANDROID_SDK=C:\Users\nikita\AppData\Local\Android\Sdk
SET EMULATOR_PATH=%ANDROID_SDK%\emulator
SET PATH=%EMULATOR_PATH%;%PATH%

if not exist "%EMULATOR_PATH%\emulator.exe" (
    echo ERROR: Emulator not found!
    pause
    exit /b 1
)

echo Available AVDs:
"%EMULATOR_PATH%\emulator.exe" -list-avds
echo.

SET /P AVD_NAME="Enter AVD name: "

if "%AVD_NAME%"=="" (
    echo ERROR: No AVD name provided
    pause
    exit /b 1
)

echo.
echo Starting emulator (normal boot): %AVD_NAME%
echo.

REM Start with GPU acceleration and more memory
"%EMULATOR_PATH%\emulator.exe" -avd "%AVD_NAME%" -gpu host -memory 2048

pause
