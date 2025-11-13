# ⚡ QuickBasket - Quick Start Guide

## 🚀 First Time Setup (30 minutes)

### 1. Install Flutter (10 min)
```bash
# Download from: https://docs.flutter.dev/get-started/install
# Extract and add to PATH
flutter doctor
```

### 2. Install Android Studio (10 min)
```bash
# Download from: https://developer.android.com/studio
# Install Android SDK
flutter doctor --android-licenses
```

### 3. Setup Firebase (10 min)
```bash
npm install -g firebase-tools
dart pub global activate flutterfire_cli
firebase login
cd /path/to/quickbasket
flutterfire configure
flutter pub get
```

---

## 💨 Running the App (5 seconds)

### Start Emulator + Run
```bash
# One command to rule them all!
flutter run
```

### Or step by step:
```bash
# 1. List available devices
flutter devices

# 2. Start specific device
flutter emulators --launch <emulator_id>

# 3. Run app
flutter run
```

---

## 🔥 Essential Commands

### Development
```bash
# Install dependencies
flutter pub get

# Run app
flutter run

# Hot reload (while running)
# Press 'r' in terminal

# Hot restart (while running)
# Press 'R' in terminal

# Run on specific device
flutter run -d <device-name>

# Run in release mode
flutter run --release
```

### Building
```bash
# Build Android APK
flutter build apk

# Build Android App Bundle (for Play Store)
flutter build appbundle

# Build iOS (macOS only)
flutter build ios

# Build Web
flutter build web
```

### Debugging
```bash
# Check for issues
flutter doctor

# Clean build files
flutter clean

# View logs
flutter logs

# Open DevTools
flutter run --start-paused
```

### Firebase
```bash
# Configure Firebase
flutterfire configure

# Login to Firebase
firebase login

# Deploy Firestore rules
firebase deploy --only firestore:rules

# View Firebase logs
firebase functions:log
```

---

## 📱 Platform-Specific Quick Start

### Android
```bash
# Check devices
adb devices

# Install APK
adb install build/app/outputs/flutter-apk/app-debug.apk

# View logs
adb logcat
```

### iOS (macOS only)
```bash
# Open simulator
open -a Simulator

# Install pods
cd ios && pod install && cd ..

# Run on device
flutter run --device-id=<device-id>
```

### Web
```bash
# Run on Chrome
flutter run -d chrome

# Run on Edge
flutter run -d edge

# Build for production
flutter build web --release
```

---

## 🎯 Testing Quick Commands

### Create Test User
1. Run app: `flutter run`
2. Click "Sign Up"
3. Use these test credentials:
   - **Name:** Test User
   - **Email:** test@example.com
   - **Password:** Test1234

### Verify in Firebase
```bash
# Open Firebase Console
open https://console.firebase.google.com/
# Navigate to: Authentication → Users
```

---

## 🐛 Quick Troubleshooting

### Problem: "Flutter command not found"
```bash
# Solution: Add to PATH and restart terminal
export PATH="$PATH:/path/to/flutter/bin"
source ~/.bashrc  # or ~/.zshrc
```

### Problem: "No devices found"
```bash
# Solution 1: Start emulator
flutter emulators
flutter emulators --launch <emulator_id>

# Solution 2: Use web
flutter run -d chrome
```

### Problem: "Firebase not initialized"
```bash
# Solution: Reconfigure Firebase
flutterfire configure
flutter pub get
flutter run
```

### Problem: "Build failed"
```bash
# Solution: Clean and rebuild
flutter clean
flutter pub get
flutter run
```

### Problem: Slow emulator
```bash
# Solution: Use physical device or web
# Physical device:
flutter run -d <device-id>

# Web browser:
flutter run -d chrome
```

---

## 📂 Quick File Reference

### Need to modify something? Here's where:

```
Change colors?
→ lib/theme/app_colors.dart

Change app theme?
→ lib/theme/app_theme.dart

Modify login screen?
→ lib/screens/auth/login_screen.dart

Modify signup screen?
→ lib/screens/auth/signup_screen.dart

Change dashboard?
→ lib/screens/dashboard/dashboard_screen.dart

Add products?
→ lib/screens/dashboard/components/product_grid.dart

Change categories?
→ lib/screens/dashboard/components/category_slider.dart

Modify authentication?
→ lib/services/auth_service.dart

Change navigation?
→ lib/routes/app_router.dart
```

---

## 🎨 Quick UI Customization

### Change Primary Color
```dart
// lib/theme/app_colors.dart
static const Color primaryYellow = Color(0xFFFFE55C); // Change this!
```

### Add New Category
```dart
// lib/screens/dashboard/components/category_slider.dart
{'name': 'Milk', 'icon': '🥛'},  // Add to categories list
```

### Add New Product
```dart
// lib/screens/dashboard/components/product_grid.dart
ProductModel(
  id: '9',
  name: 'Your Product Name',
  imageUrl: 'https://your-image-url.com',
  price: 99,
  weight: '1 kg',
  // ... rest of fields
),
```

---

## 🔄 Quick Git Workflow

```bash
# Check status
git status

# Add all changes
git add .

# Commit with message
git commit -m "Add new feature"

# Push to remote
git push origin main

# Pull latest changes
git pull origin main

# Create new branch
git checkout -b feature/new-feature

# Switch branch
git checkout main
```

---

## 📊 Performance Quick Tips

```bash
# Profile app performance
flutter run --profile

# Check app size
flutter build apk --analyze-size

# Enable performance overlay (while running)
# Press 'P' in terminal

# Enable debug painting (while running)
# Press 'p' in terminal
```

---

## 🔐 Security Quick Checks

### Before deploying:
```bash
# ✅ Update Firestore rules (from test mode)
# ✅ Enable App Check
# ✅ Add API key restrictions
# ✅ Review user permissions
# ✅ Test on physical device
# ✅ Run in release mode
```

---

## 📱 Distribution Quick Guide

### Android (Google Play)
```bash
# 1. Build app bundle
flutter build appbundle --release

# 2. Find file at:
# build/app/outputs/bundle/release/app-release.aab

# 3. Upload to Play Console:
# https://play.google.com/console
```

### iOS (App Store) - macOS only
```bash
# 1. Build for iOS
flutter build ios --release

# 2. Open Xcode
open ios/Runner.xcworkspace

# 3. Archive and upload from Xcode
```

### Firebase App Distribution (Beta Testing)
```bash
# Install CLI
firebase login
firebase init appdistribution

# Deploy
flutter build apk --release
firebase appdistribution:distribute build/app/outputs/flutter-apk/app-release.apk \
  --app <your-app-id> \
  --groups testers
```

---

## 🆘 Emergency Commands

### App crashed and won't start?
```bash
flutter clean
rm -rf ios/Pods ios/Podfile.lock  # iOS only
flutter pub get
flutter run
```

### Firebase connection issues?
```bash
flutterfire configure --force
flutter pub get
flutter run
```

### Complete reset (nuclear option)?
```bash
flutter clean
flutter pub cache clean
flutter pub get
cd ios && rm -rf Pods Podfile.lock && pod install && cd ..  # iOS only
flutter doctor
flutter run
```

---

## 📚 Quick Resources

### Documentation
- Flutter: https://docs.flutter.dev/
- Firebase: https://firebase.google.com/docs/flutter
- Dart: https://dart.dev/guides

### Community
- Discord: https://discord.gg/flutter
- Reddit: r/FlutterDev
- Stack Overflow: [flutter] tag

### Learning
- Flutter Codelabs: https://docs.flutter.dev/codelabs
- Flutter YouTube: https://www.youtube.com/@flutterdev
- Dart Pad: https://dartpad.dev/

---

## 💡 Pro Tips

```bash
# 1. Use VS Code with Flutter extension
# 2. Enable hot reload for fast development
# 3. Use Flutter DevTools for debugging
# 4. Test on real device before release
# 5. Keep dependencies updated: flutter pub upgrade
# 6. Use flutter format . to format code
# 7. Run flutter analyze to check for issues
```

---

## ⌨️ Keyboard Shortcuts (While App Running)

```
r  - Hot reload
R  - Hot restart
v  - Open DevTools in browser
w  - Dump widget hierarchy
t  - Dump rendering tree
L  - Dump layer tree
S  - Dump accessibility tree
p  - Toggle debug painting
P  - Toggle performance overlay
o  - Toggle platform override
z  - Toggle elevation
q  - Quit
h  - Show help
```

---

## 🎯 Daily Development Workflow

```bash
# Morning routine
git pull origin main
flutter pub get
flutter run

# Make changes
# Press 'r' for hot reload

# Before commit
flutter analyze
flutter format .
git add .
git commit -m "Your message"
git push

# End of day
flutter clean  # Optional, saves disk space
```

---

**Need more help?** Check the full README.md or SETUP_GUIDE.md files!

Happy Coding! 🚀
