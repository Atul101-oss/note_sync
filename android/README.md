# Connecting via ADB (USB & Wireless)

To test your app, you must connect your Android device using the Android Debug Bridge (ADB).

## Step 1: Enable Developer Options
1.  On your phone, go to **Settings > About Phone**.
2.  Tap **Build Number** 7 times until it says "You are now a developer!".
3.  Go to **Settings > System > Developer Options**.
4.  Enable **USB Debugging**.

## Step 2: Connect via USB
1.  Connect your phone to your computer with a high-quality USB cable.
2.  On your computer, open a terminal and run:
    ```bash
    adb devices
    ```
3.  **Check your phone!** A popup will ask: "Allow USB debugging?". Check "Always allow from this computer" and tap **Allow**.
4.  Run `adb devices` again. You should see your device ID followed by `device`.

## Step 3: Connect via Wireless ADB (Optional)
If you are on the same WiFi network and running **Android 11+**:
1.  In **Developer Options**, tap **Wireless Debugging** and turn it on.
2.  Tap **Pair device with pairing code**. Note the IP, Port, and Code.
3.  On your computer:
    ```bash
    adb pair <IP>:<PORT>
    # Enter pairing code when prompted
    adb connect <IP_OF_DEVICE>:<DEBUGGING_PORT>
    ```

## Troubleshooting
- **No devices listed?** Try a different cable or USB port.
- **Unauthorized?** Unplug and replug, then look for the "Allow" popup on your phone.
- **ADB command not found?** Install the `adb` tool (e.g., `sudo apt install adb` on Ubuntu).

## Build and Install

1.  **Open Terminal**: Open a terminal in the `android` directory.
2.  **Ensure Path**: Make sure you have the Android SDK in your path (or set `ANDROID_HOME`).
3.  **Run with Gradle**:
    ```bash
    ./gradlew installDebug
    ```
    *Note: If you don't have the gradle wrapper, you can install gradle on your system and run `gradle installDebug`.*

4.  **Launch App**:
    After installation, you can launch it manually or use ADB:
    ```bash
    adb shell am start -n com.example.notessync/.MainActivity
    ```

## Terminal Controls
- **Build APK**: `./gradlew assembleDebug`
- **Clean Project**: `./gradlew clean`
- **Check Connected Devices**: `adb devices`
