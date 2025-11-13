# 🎯 QuickBasket Setup Guide (Beginner-Friendly)

This guide will walk you through setting up Flutter and running the QuickBasket app for the first time.

## 📋 Checklist

Before starting, you'll need:
- [ ] A computer (Windows, macOS, or Linux)
- [ ] Internet connection
- [ ] Gmail account (for Firebase)
- [ ] About 2-3 GB of free disk space
- [ ] 30-45 minutes of time

---

## Part 1: Install Flutter (20 minutes)

### Step 1.1: Download Flutter

**Windows:**
1. Go to: https://docs.flutter.dev/get-started/install/windows/mobile
2. Click "Download Flutter SDK"
3. Save the zip file

**macOS:**
1. Go to: https://docs.flutter.dev/get-started/install/macos/mobile-ios
2. Download the appropriate version (Intel or Apple Silicon)

**Linux:**
1. Go to: https://docs.flutter.dev/get-started/install/linux
2. Download the tar.xz file

### Step 1.2: Extract Flutter

**Windows:**
```
1. Extract the zip to C:\src\flutter
2. DO NOT extract to Program Files (requires admin)
```

**macOS/Linux:**
```bash
cd ~/development
unzip ~/Downloads/flutter_macos_*.zip
# or
tar xf ~/Downloads/flutter_linux_*.tar.xz
```

### Step 1.3: Add Flutter to PATH

**Windows:**
1. Search "Environment Variables" in Start menu
2. Click "Environment Variables" button
3. Under "User variables", find "Path"
4. Click "Edit"
5. Click "New"
6. Add: `C:\src\flutter\bin`
7. Click "OK" on all windows
8. **RESTART your terminal/command prompt**

**macOS (using zsh):**
```bash
echo 'export PATH="$PATH:$HOME/development/flutter/bin"' >> ~/.zshrc
source ~/.zshrc
```

**Linux (using bash):**
```bash
echo 'export PATH="$PATH:$HOME/development/flutter/bin"' >> ~/.bashrc
source ~/.bashrc
```

### Step 1.4: Verify Installation

Open a **NEW** terminal/command prompt and run:
```bash
flutter doctor
```

You should see output like:
```
Doctor summary (to see all details, run flutter doctor -v):
[✓] Flutter (Channel stable, 3.x.x, on ...)
[✗] Android toolchain - develop for Android devices
[✗] Xcode - develop for iOS and macOS
[✗] Chrome - develop for the web
...
```

Don't worry about the ✗ marks yet! We'll fix them next.

---

## Part 2: Install Android Studio (15 minutes)

### Step 2.1: Download Android Studio

1. Go to: https://developer.android.com/studio
2. Download Android Studio
3. Install it (accept all defaults)

### Step 2.2: Install Android SDK

1. Open Android Studio
2. Click "More Actions" → "SDK Manager"
3. Under "SDK Platforms", check:
   - Android 13 (Tiramisu)
   - Android 12 (S)
4. Under "SDK Tools", check:
   - Android SDK Build-Tools
   - Android SDK Command-line Tools
   - Android SDK Platform-Tools
   - Android Emulator
5. Click "Apply" → Wait for download → Click "OK"

### Step 2.3: Accept Android Licenses

In terminal, run:
```bash
flutter doctor --android-licenses
```

Type `y` for each prompt and press Enter.

### Step 2.4: Create Virtual Device (Emulator)

1. In Android Studio, click "More Actions" → "Virtual Device Manager"
2. Click "Create Device"
3. Select "Pixel 6" → Click "Next"
4. Select "S" (API 31) → Click "Download" → Wait → Click "Next"
5. Click "Finish"

### Step 2.5: Verify

Run `flutter doctor` again. You should now see:
```
[✓] Android toolchain - develop for Android devices
```

---

## Part 3: Setup Firebase (10 minutes)

### Step 3.1: Install Node.js (if not installed)

1. Check if Node.js is installed:
   ```bash
   node --version
   ```

2. If not installed, download from: https://nodejs.org/
3. Install it (LTS version recommended)

### Step 3.2: Install Firebase CLI

```bash
npm install -g firebase-tools
```

### Step 3.3: Install FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
```

Add to PATH if needed:
**Windows:** Add `%USERPROFILE%\AppData\Local\Pub\Cache\bin` to PATH
**macOS/Linux:** Add `$HOME/.pub-cache/bin` to PATH

### Step 3.4: Login to Firebase

```bash
firebase login
```

This will open a browser. Sign in with your Google account.

### Step 3.5: Create Firebase Project

1. Go to: https://console.firebase.google.com/
2. Click "Add project"
3. Project name: **QuickBasket**
4. Disable Google Analytics (for now)
5. Click "Create project"
6. Wait... Click "Continue"

### Step 3.6: Enable Email Authentication

1. In Firebase Console, click "Authentication"
2. Click "Get started"
3. Click "Sign-in method" tab
4. Click "Email/Password"
5. Toggle **Enable**
6. Click "Save"

### Step 3.7: Create Firestore Database

1. In Firebase Console, click "Firestore Database"
2. Click "Create database"
3. Select "Start in test mode"
4. Choose location (closest to you)
5. Click "Enable"

---

## Part 4: Configure Your App (5 minutes)

### Step 4.1: Navigate to Project

Open terminal and navigate to your project:
```bash
cd /path/to/quickbasket
# Replace /path/to/ with actual path
```

**Example:**
```bash
# Windows
cd C:\Users\YourName\quickbasket

# macOS/Linux
cd ~/Projects/quickbasket
```

### Step 4.2: Configure Firebase

Run:
```bash
flutterfire configure
```

You'll see prompts:
1. "Select a Firebase project" → Choose **QuickBasket**
2. "Which platforms?" → Press **Space** to select:
   - ✓ android
   - ✓ ios (if on macOS)
   - ✓ web (optional)
3. Press **Enter**

Wait for configuration... You'll see:
```
✓ Firebase configuration files generated
```

### Step 4.3: Install Dependencies

```bash
flutter pub get
```

You should see:
```
Running "flutter pub get"...
Resolving dependencies...
Got dependencies!
```

---

## Part 5: Run the App! 🚀

### Step 5.1: Start Emulator

**Option A: From Android Studio**
1. Open Android Studio
2. Click "Virtual Device Manager"
3. Click ▶️ play button next to your device

**Option B: From Terminal**
```bash
flutter emulators
flutter emulators --launch <emulator_id>
```

Wait for emulator to fully boot (you'll see home screen).

### Step 5.2: Run the App

```bash
flutter run
```

You'll see:
```
Launching lib/main.dart on sdk gphone64 arm64 in debug mode...
Running Gradle task 'assembleDebug'...
✓ Built build/app/outputs/flutter-apk/app-debug.apk
Installing build/app/outputs/flutter-apk/app-debug.apk...
Syncing files to device sdk gphone64 arm64...
Flutter run key commands.
r Hot reload.
R Hot restart.
```

**First run takes 2-5 minutes!** Subsequent runs are much faster.

---

## Part 6: Test the App ✅

### Test 6.1: Signup

1. App opens on **Login Screen**
2. Click "**Sign Up**" button
3. Fill in:
   - **Name:** John Doe
   - **Email:** john@example.com
   - **Password:** Test1234
   - **Confirm Password:** Test1234
4. Click "**Create Account**"
5. ✓ Should navigate to Dashboard automatically

### Test 6.2: Dashboard

You should see:
- ✓ Top bar with location and search
- ✓ Category chips (Atta, Rice, Dal, Oil, etc.)
- ✓ Product grid with images and prices
- ✓ Bottom navigation (Home, Cart, Orders, Profile)

### Test 6.3: Navigation

1. Click **Cart** tab → See "Your cart is empty"
2. Click **Orders** tab → See "No orders yet"
3. Click **Profile** tab → See your name and email
4. Click **Home** tab → Back to products

### Test 6.4: Logout & Login

1. Go to **Profile** tab
2. Click "**Logout**" button
3. Confirm logout
4. ✓ Should return to Login screen
5. Login with:
   - **Email:** john@example.com
   - **Password:** Test1234
6. ✓ Should show Dashboard again

### Test 6.5: Verify Firebase

1. Go to Firebase Console: https://console.firebase.google.com/
2. Select **QuickBasket** project
3. Click **Authentication**
   - ✓ You should see your test user listed
4. Click **Firestore Database**
   - ✓ You should see `users` collection with your user data

---

## 🎉 Success!

You've successfully set up and run the QuickBasket app!

### What You Have Now:
- ✅ Flutter development environment
- ✅ Android emulator running
- ✅ Firebase project connected
- ✅ Working login/signup
- ✅ Blinkit-style dashboard
- ✅ Profile management

---

## 📱 Running on Physical Device

### Android:

1. **Enable Developer Options:**
   - Go to Settings → About Phone
   - Tap "Build Number" 7 times
   - Go back → Developer Options now visible

2. **Enable USB Debugging:**
   - Settings → Developer Options
   - Enable "USB Debugging"

3. **Connect Device:**
   - Connect phone via USB
   - Allow USB debugging popup on phone

4. **Run:**
   ```bash
   flutter devices  # Verify device is detected
   flutter run
   ```

### iOS (macOS only):

1. Open Xcode
2. Connect iPhone via cable
3. Trust computer on iPhone
4. In terminal:
   ```bash
   flutter run
   ```

---

## 🐛 Common Issues & Solutions

### Issue: "flutter: command not found"
**Solution:** You didn't add Flutter to PATH or didn't restart terminal. Go back to Part 1, Step 1.3.

### Issue: "No devices found"
**Solution:** Start the Android emulator first (Part 5, Step 5.1).

### Issue: "Firebase not initialized"
**Solution:** Run `flutterfire configure` again (Part 4, Step 4.2).

### Issue: "Could not resolve package"
**Solution:** Run `flutter clean` then `flutter pub get`.

### Issue: Emulator is very slow
**Solution:** 
- Make sure you have at least 8GB RAM
- In Android Studio → AVD Manager → Edit your device → Show Advanced Settings
- Increase RAM to 2048 MB
- Graphics: Hardware - GLES 2.0

### Issue: "Gradle build failed"
**Solution:**
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter run
```

---

## 💡 Development Tips

### Hot Reload
While app is running, press `r` in terminal to see changes instantly!

### Hot Restart
Press `R` to restart the app (useful for major changes).

### Debug Console
Check terminal for errors and print statements.

### Flutter DevTools
In terminal while app running:
```bash
flutter run --start-paused
```
Then open the DevTools URL shown.

---

## 📚 Learning Resources

### Official Documentation:
- Flutter: https://docs.flutter.dev/
- Firebase: https://firebase.google.com/docs/flutter/setup
- Dart Language: https://dart.dev/guides

### Video Tutorials:
- Flutter Official Channel: https://www.youtube.com/@flutterdev
- Firebase: https://www.youtube.com/@Firebase

### Community:
- Flutter Discord: https://discord.gg/flutter
- Stack Overflow: Tag `flutter`
- Reddit: r/FlutterDev

---

## 🚀 What's Next?

Now that you have the app running:

1. **Explore the code:**
   - Open project in VS Code
   - Start with `lib/main.dart`
   - Check out `lib/screens/` for UI code

2. **Make changes:**
   - Try changing colors in `lib/theme/app_colors.dart`
   - Modify text in login screen
   - Add more categories
   - Press `r` to hot reload!

3. **Phase 2 features (coming soon):**
   - Google Sign-In
   - Real cart functionality
   - Checkout flow
   - Payment integration

---

**🎊 Congratulations! You're now a Flutter developer!**

Need help? Check the troubleshooting section or review the main README.md file.
