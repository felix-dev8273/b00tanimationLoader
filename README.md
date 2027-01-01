# b00tanimationLoader

A universal, systemless Magisk module that automatically detects your device's boot animation path and loads your custom `bootanimation.zip` directly from internal storage — no need to repackage or reflash the module every time you want a new animation.

## ✨ Features
- **Auto-Detection:** Automatically finds the stock boot animation path across AOSP, Pixel, MIUI/HyperOS, OxygenOS, and custom ROMs.
- **Easy Swapping:** Just drop your custom `.zip` into `sdcard/b00tanimationLoader/` and reboot.
- **Smart File Matching:** Looks for `bootanimation.zip` first, or automatically picks up any `.zip` file placed in the folder.
- **Bootloop Safe:** If the folder is empty or the file is removed, the device safely falls back to the stock boot animation.
- **Magisk Update Support:** Built-in `update.json` integration for seamless updates inside the Magisk app.

## 📥 Installation
1. Download the latest `b00tanimationLoader-vX.X.zip` from the [Releases](../../releases) page.
2. Open the **Magisk** app → go to **Modules** → **Install from storage**.
3. Select the downloaded `.zip` file and reboot your device.

## 🚀 Usage
1. After rebooting, open your file manager and navigate to `Internal Storage/b00tanimationLoader/` (`sdcard/b00tanimationLoader/`).
2. Copy your custom boot animation `.zip` into this folder.
   > **Important:** Make sure your custom `bootanimation.zip` is compressed using the **Store (No compression)** method, otherwise Android will display a black screen during boot.
3. Reboot your phone to enjoy your new boot animation!
4. To restore the stock animation, simply delete your `.zip` file from `sdcard/b00tanimationLoader/` and reboot.

## ⚠️ Compatibility
- Works with **Magisk**, **KernelSU**, and **APatch**.
- **Note for Samsung devices:** Stock Samsung firmware (OneUI) uses proprietary `.qmg` files instead of standard Android `bootanimation.zip`. This module will only work on Samsung devices running AOSP-based custom ROMs or modified `bootanimation` binaries.
