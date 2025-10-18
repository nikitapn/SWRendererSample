# Emulator Script Usage Examples

## Updated with Numbered Selection! 🎯

The emulator scripts now show numbered lists for easier selection.

### Example Output - start-emulator.bat

```
============================================
Quick Start Emulator (Normal Boot)
============================================

Available AVDs:
----------------------------------------
1. Pixel_6_API_34
2. Pixel_Tablet_API_34
3. Medium_Phone_API_33
----------------------------------------

Enter AVD number (1-3): 2

Starting emulator (normal boot): Pixel_Tablet_API_34
```

Just type **`2`** instead of **`Pixel_Tablet_API_34`**! 🎉

### Example Output - start-emulator-cold-boot.bat

```
============================================
Android Emulator Cold Boot
============================================

Available AVDs:
----------------------------------------
1. Pixel_6_API_34
2. Pixel_Tablet_API_34
3. Medium_Phone_API_33
----------------------------------------

Enter AVD number (1-3, or press Enter for #1): 

Using AVD #1: Pixel_6_API_34

Starting emulator with COLD BOOT: Pixel_6_API_34
This will erase all data and start fresh...

Press any key to continue...
```

If you press **Enter** without typing anything, it uses the first AVD automatically!

### Quick Reference

| Old Way | New Way |
|---------|---------|
| Type: `Pixel_6_API_34` | Type: `1` |
| Type: `Medium_Phone_API_33` | Type: `3` |
| Remember exact name | Just remember position |

### Features

✅ **Numbered list** - Easy to see all AVDs  
✅ **Simple input** - Just type a number  
✅ **Default selection** - Press Enter for first AVD (cold boot script)  
✅ **Error handling** - Invalid numbers show helpful error  

Enjoy the improved workflow! 🚀
