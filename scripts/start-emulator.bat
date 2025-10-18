@echo off
REM ============================================
REM Quick Start Emulator (Normal Boot)
REM For faster startup when emulator was previously running
REM ============================================

SETLOCAL EnableDelayedExpansion

SET ANDROID_SDK=C:\Users\nikita\AppData\Local\Android\Sdk
SET EMULATOR_PATH=%ANDROID_SDK%\emulator
SET PATH=%EMULATOR_PATH%;%PATH%

if not exist "%EMULATOR_PATH%\emulator.exe" (
    echo ERROR: Emulator not found!
    pause
    exit /b 1
)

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

SET /P CHOICE="Enter AVD number (1-%COUNT%): "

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
echo Starting emulator (normal boot): %AVD_NAME%
echo.

REM Start with GPU acceleration and more memory
"%EMULATOR_PATH%\emulator.exe" -avd "%AVD_NAME%" -gpu host -memory 2048

pause
