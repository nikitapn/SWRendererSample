# Quick Reference - Windows Scripts

## Emulator & ADB Locations

```
Android SDK:  C:\Users\nikita\AppData\Local\Android\Sdk
Emulator:     C:\Users\nikita\AppData\Local\Android\Sdk\emulator\emulator.exe
ADB:          C:\Users\nikita\AppData\Local\Android\Sdk\platform-tools\adb.exe
AVD Storage:  C:\Users\nikita\.android\avd\
```

## Available Scripts

| Script | Purpose | Usage |
|--------|---------|-------|
| `start-emulator-cold-boot.bat` | Clean boot (wipes data) | Double-click or run from cmd |
| `start-emulator.bat` | Normal boot (faster) | Double-click or run from cmd |
| `install-app.bat` | Install APK to device | Run after building |
| `build-and-install.bat` | Build + Install + Launch | One command does it all |

## Quick Commands

### From Windows Command Prompt

```cmd
REM Navigate to project
cd C:\path\to\SWRendererSample

REM Cold boot emulator
scripts\start-emulator-cold-boot.bat

REM Build project
gradlew.bat assembleDebug

REM Install to device
scripts\install-app.bat

REM Or do everything at once
scripts\build-and-install.bat
```

### Manual ADB Commands

```cmd
REM List devices
C:\Users\nikita\AppData\Local\Android\Sdk\platform-tools\adb.exe devices

REM Install APK manually
C:\Users\nikita\AppData\Local\Android\Sdk\platform-tools\adb.exe install -r app\build\outputs\apk\debug\app-debug.apk

REM Uninstall app
C:\Users\nikita\AppData\Local\Android\Sdk\platform-tools\adb.exe uninstall com.example.swrenderersample

REM Launch app
C:\Users\nikita\AppData\Local\Android\Sdk\platform-tools\adb.exe shell am start -n com.example.swrenderersample/.MainActivity

REM View logs
C:\Users\nikita\AppData\Local\Android\Sdk\platform-tools\adb.exe logcat | findstr "SDL-Sample"

REM Kill ADB server (if stuck)
C:\Users\nikita\AppData\Local\Android\Sdk\platform-tools\adb.exe kill-server
C:\Users\nikita\AppData\Local\Android\Sdk\platform-tools\adb.exe start-server
```

### List AVDs

```cmd
C:\Users\nikita\AppData\Local\Android\Sdk\emulator\emulator.exe -list-avds
```

## Typical Workflow

### Development (Fast)
1. `start-emulator.bat` ← Start emulator (keeps data)
2. Make code changes
3. `build-and-install.bat` ← Build, install, and launch

### Clean Testing
1. `start-emulator-cold-boot.bat` ← Fresh start
2. Wait for boot
3. `build-and-install.bat` ← Install and test

### Physical Device Testing
1. Connect device via USB
2. Enable USB debugging on device
3. `build-and-install.bat` ← Automatically detects device

## Troubleshooting

**Emulator not found?**
→ Check: `C:\Users\nikita\AppData\Local\Android\Sdk\emulator\emulator.exe`

**No AVDs available?**
→ Create one in Android Studio: Tools > AVD Manager

**ADB device not found?**
```cmd
C:\Users\nikita\AppData\Local\Android\Sdk\platform-tools\adb.exe kill-server
C:\Users\nikita\AppData\Local\Android\Sdk\platform-tools\adb.exe start-server
C:\Users\nikita\AppData\Local\Android\Sdk\platform-tools\adb.exe devices
```

**Installation fails?**
→ Enable USB debugging in device Settings > Developer options
→ Accept authorization dialog on device
→ Try uninstalling old version first

## Notes

- All scripts can be double-clicked from Windows Explorer
- Scripts automatically find SDK at standard location
- Modify `ANDROID_SDK` variable if your SDK is elsewhere
- Scripts work with both emulators and physical devices
