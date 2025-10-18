@echo off
REM ============================================
REM Android App Installation Script
REM ============================================

SETLOCAL

REM Set Android SDK path (adjust if your SDK is in a different location)
SET ANDROID_SDK=C:\Users\nikita\AppData\Local\Android\Sdk

REM Set ADB path
SET ADB_PATH=%ANDROID_SDK%\platform-tools
SET ADB=%ADB_PATH%\adb.exe

REM Add to PATH temporarily
SET PATH=%ADB_PATH%;%PATH%

echo.
echo ============================================
echo Android App Installation via ADB
echo ============================================
echo.

REM Check if ADB exists
if not exist "%ADB%" (
    echo ERROR: ADB not found at %ADB_PATH%
    echo Please check your Android SDK installation.
    pause
    exit /b 1
)

REM Check for connected devices
echo Checking for connected devices...
"%ADB%" devices

REM Wait for device
echo.
echo Waiting for device to be ready...
"%ADB%" wait-for-device
echo Device detected!

REM Find the APK (look for debug build)
SET APK_PATH=..\app\build\outputs\apk\debug\app-debug.apk

if not exist "%APK_PATH%" (
    echo.
    echo ERROR: APK not found at %APK_PATH%
    echo.
    echo Please build the app first using:
    echo   gradlew.bat assembleDebug
    echo.
    pause
    exit /b 1
)

echo.
echo APK found: %APK_PATH%
echo.

REM Get APK info
for %%I in ("%APK_PATH%") do (
    echo APK Size: %%~zI bytes
    echo Modified: %%~tI
)

echo.
echo Installing application...
echo ----------------------------------------

REM Install the APK
"%ADB%" install -r "%APK_PATH%"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ============================================
    echo SUCCESS: App installed successfully!
    echo ============================================
    echo.
    echo You can now launch the app on your device:
    echo   Package: com.example.swrenderersample
    echo.
) else (
    echo.
    echo ============================================
    echo ERROR: Installation failed!
    echo ============================================
    echo.
    echo Common fixes:
    echo   1. Make sure USB debugging is enabled
    echo   2. Try: adb kill-server ^&^& adb start-server
    echo   3. Check device is authorized
    echo.
)

pause
