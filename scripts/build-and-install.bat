@echo off
REM ============================================
REM Build and Install App (All-in-One)
REM ============================================

SETLOCAL

echo.
echo ============================================
echo Build and Install SW Renderer Sample
echo ============================================
echo.

REM Change to project root
cd /d "%~dp0\.."

REM Check if gradlew exists
if not exist "gradlew.bat" (
    echo ERROR: gradlew.bat not found!
    echo Make sure you're running this from the scripts folder.
    pause
    exit /b 1
)

echo Step 1/3: Building APK...
echo ----------------------------------------
call gradlew.bat assembleDebug

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ============================================
    echo BUILD FAILED!
    echo ============================================
    pause
    exit /b 1
)

echo.
echo Step 2/3: Checking for device...
echo ----------------------------------------

SET ANDROID_SDK=C:\Users\nikita\AppData\Local\Android\Sdk
SET ADB=%ANDROID_SDK%\platform-tools\adb.exe

if not exist "%ADB%" (
    echo ERROR: ADB not found at %ADB%
    pause
    exit /b 1
)

"%ADB%" wait-for-device
echo Device ready!

echo.
echo Step 3/3: Installing APK...
echo ----------------------------------------

SET APK_PATH=app\build\outputs\apk\debug\app-debug.apk

"%ADB%" install -r "%APK_PATH%"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ============================================
    echo SUCCESS! 
    echo ============================================
    echo.
    
    REM Ask if user wants to launch the app
    SET /P LAUNCH="Launch app now? (Y/N): "
    if /I "%LAUNCH%"=="Y" (
        echo.
        echo Launching app...
        "%ADB%" shell am start -n com.example.swrenderersample/.MainActivity
        echo.
        echo App launched!
    )
) else (
    echo.
    echo ============================================
    echo INSTALLATION FAILED!
    echo ============================================
)

echo.
pause
