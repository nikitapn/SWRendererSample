# Windows Scripts for Android Development

This directory contains batch scripts to help with Android development on Windows.

## Prerequisites

- Android SDK installed at: `C:\Users\nikita\AppData\Local\Android\Sdk`
- At least one AVD (Android Virtual Device) created in Android Studio
- USB Debugging enabled on physical device (for installation script)

## Scripts

### 1. `start-emulator-cold-boot.bat`
**Purpose**: Boot Android emulator from scratch (cold boot)

**What it does**:
- Erases all data and starts fresh
- Lists available AVDs
- Allows you to select which AVD to boot
- Performs a clean cold boot with `-no-snapshot-load -wipe-data`

**When to use**:
- When emulator is acting strangely
- Need to test app on clean device
- Want to reset emulator state completely

**Usage**:
```cmd
cd scripts
start-emulator-cold-boot.bat
```

### 2. `start-emulator.bat`
**Purpose**: Quick emulator startup (normal boot)

**What it does**:
- Starts emulator normally (preserves data)
- Uses GPU acceleration
- Allocates 2GB RAM

**When to use**:
- Regular development work
- Want to keep emulator data/apps
- Faster startup time

**Usage**:
```cmd
cd scripts
start-emulator.bat
```

### 3. `install-app.bat`
**Purpose**: Install the app APK to connected device/emulator

**What it does**:
- Checks if ADB is available
- Waits for device to be ready
- Finds the debug APK at `app\build\outputs\apk\debug\app-debug.apk`
- Installs with `-r` flag (reinstall keeping data)

**When to use**:
- After building the app
- Want to test on device/emulator
- Faster than using Android Studio

**Usage**:
```cmd
cd scripts
install-app.bat
```

## Typical Workflow

### First Time / Clean Start
```cmd
# 1. Start emulator with cold boot
start-emulator-cold-boot.bat

# 2. Wait for emulator to fully boot (in another terminal)
# 3. Build the app
cd ..
gradlew.bat assembleDebug

# 4. Install the app
cd scripts
install-app.bat
```

### Regular Development
```cmd
# 1. Start emulator (normal boot - faster)
start-emulator.bat

# 2. Build and install
cd ..
gradlew.bat assembleDebug
cd scripts
install-app.bat
```

## Finding Your AVD Location

AVDs are typically stored at:
- `C:\Users\nikita\.android\avd\`

Each AVD has a `.avd` folder and a `.ini` file.

To list AVDs from command line:
```cmd
C:\Users\nikita\AppData\Local\Android\Sdk\emulator\emulator.exe -list-avds
```

## Troubleshooting

### Emulator won't start
1. Check Android SDK path in the script
2. Make sure you have created at least one AVD in Android Studio
3. Try: `Tools > AVD Manager` in Android Studio

### ADB not found
1. Check the path: `C:\Users\nikita\AppData\Local\Android\Sdk\platform-tools\adb.exe`
2. Update `ANDROID_SDK` variable in scripts if your SDK is elsewhere

### Device not detected
```cmd
# Kill and restart ADB server
C:\Users\nikita\AppData\Local\Android\Sdk\platform-tools\adb.exe kill-server
C:\Users\nikita\AppData\Local\Android\Sdk\platform-tools\adb.exe start-server
C:\Users\nikita\AppData\Local\Android\Sdk\platform-tools\adb.exe devices
```

### Installation fails
1. Make sure USB debugging is enabled (Settings > Developer options)
2. Accept the authorization dialog on device
3. Try uninstalling old version first:
   ```cmd
   adb uninstall com.example.swrenderersample
   ```

## Customization

### Change SDK Path
Edit the `ANDROID_SDK` variable at the top of each script:
```batch
SET ANDROID_SDK=C:\Your\Custom\Path\Android\Sdk
```

### Change Default AVD
Edit the script to set a default AVD name:
```batch
SET AVD_NAME=Pixel_6_API_34
```

### GPU Acceleration Options
In `start-emulator.bat`, you can change GPU mode:
- `-gpu host` - Use host GPU (fastest)
- `-gpu swiftshader_indirect` - Software rendering
- `-gpu angle_indirect` - ANGLE backend
- `-gpu guest` - Use guest GPU

## Additional Commands

### Build + Install (All-in-one)
Create a file `build-and-install.bat`:
```batch
@echo off
cd ..
call gradlew.bat assembleDebug
if %ERRORLEVEL% EQU 0 (
    cd scripts
    call install-app.bat
)
```

### Launch App After Install
Add this to the end of `install-app.bat`:
```batch
echo Launching app...
"%ADB%" shell am start -n com.example.swrenderersample/.MainActivity
```
