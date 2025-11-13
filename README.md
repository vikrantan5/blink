# QuickBasket - Blinkit Clone 🛒

A Flutter-based grocery delivery app inspired by Blinkit, featuring Firebase authentication and real-time data management.

## 📱 Features (Phase 1)

### Authentication
- ✅ Email/Password Login & Signup
- ✅ Form validation with password strength requirements
- ✅ User profile storage in Firestore
- ⏳ Google Sign-In (Coming in Phase 2)

### Dashboard
- ✅ Blinkit-style UI with yellow theme (#FFE55C)
- ✅ Location-based delivery display
- ✅ Search bar (UI ready)
- ✅ Horizontal category slider
- ✅ Product grid with static data
- ✅ Bottom navigation (Home, Cart, Orders, Profile)

### UI/UX
- ✅ Material 3 design
- ✅ Google Fonts (Poppins)
- ✅ Responsive layouts
- ✅ Professional card designs

## 🚀 Setup Instructions (First Time)

### Prerequisites

Since you've never worked with Flutter, follow these steps:

### Step 1: Install Flutter SDK

#### For Windows:
1. Download Flutter SDK from: https://docs.flutter.dev/get-started/install/windows
2. Extract the zip file to `C:\src\flutter`
3. Add Flutter to PATH:
   - Search "Environment Variables" in Windows
   - Edit "Path" under System Variables
   - Add: `C:\src\flutter\bin`
4. Open new Command Prompt and run:
   ```bash
   flutter doctor
   ```

#### For macOS:
1. Download Flutter SDK from: https://docs.flutter.dev/get-started/install/macos
2. Extract and move to desired location
3. Add to PATH in `~/.zshrc` or `~/.bash_profile`:
   ```bash
   export PATH="$PATH:/path/to/flutter/bin"
   ```
4. Run:
   ```bash
   flutter doctor
   ```

#### For Linux:
1. Download Flutter SDK from: https://docs.flutter.dev/get-started/install/linux
2. Extract the file
3. Add to PATH in `~/.bashrc`:
   ```bash
   export PATH="$PATH:/path/to/flutter/bin"
   ```
4. Run:
   ```bash
   flutter doctor
   ```

### Step 2: Install Required Tools

After running `flutter doctor`, install any missing requirements:

- **Android Studio** (for Android development)
  - Download from: https://developer.android.com/studio
  - Install Android SDK
  - Create an Android Virtual Device (AVD) for emulator

- **Xcode** (for iOS development - macOS only)
  - Install from Mac App Store
  - Run: `sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer`
  - Run: `sudo xcodebuild -runFirstLaunch`

- **VS Code** (Recommended IDE)
  - Download from: https://code.visualstudio.com/
  - Install Flutter extension
  - Install Dart extension

### Step 3: Setup Firebase

1. **Create Firebase Project:**
   - Go to https://console.firebase.google.com/
   - Click "Add project"
   - Name it "QuickBasket" (or your preferred name)
   - Disable Google Analytics (optional for prototype)
   - Click "Create project"

2. **Install Firebase CLI:**
   ```bash
   npm install -g firebase-tools
   ```
   
3. **Install FlutterFire CLI:**
   ```bash
   dart pub global activate flutterfire_cli
   ```

4. **Login to Firebase:**
   ```bash
   firebase login
   ```

5. **Configure Firebase for Flutter:**
   Navigate to your project directory and run:
   ```bash
   cd /path/to/your/project
   flutterfire configure
   ```
   
   - Select your Firebase project
   - Select platforms: Android, iOS (and web if needed)
   - This will create `firebase_options.dart` automatically

6. **Enable Authentication in Firebase Console:**
   - Go to Firebase Console → Your Project
   - Click "Authentication" → "Get Started"
   - Go to "Sign-in method" tab
   - Enable "Email/Password"
   - Save

7. **Create Firestore Database:**
   - Go to Firebase Console → "Firestore Database"
   - Click "Create database"
   - Start in "Test mode" (for development)
   - Choose location closest to you
   - Click "Enable"

### Step 4: Install Project Dependencies

Navigate to the project directory and run:

```bash
cd /path/to/your/project
flutter pub get
```

This will install all required packages from `pubspec.yaml`.

### Step 5: Run the App

#### Option 1: Using Android Emulator
1. Open Android Studio
2. Open AVD Manager (Tools → Device Manager)
3. Create/Start an emulator
4. In terminal, run:
   ```bash
   flutter run
   ```

#### Option 2: Using Physical Device
1. Enable Developer Options on your phone
2. Enable USB Debugging
3. Connect via USB
4. Run:
   ```bash
   flutter devices  # Verify device is detected
   flutter run
   ```

#### Option 3: Using iOS Simulator (macOS only)
1. Open Simulator from Xcode
2. Run:
   ```bash
   flutter run
   ```

#### Option 4: Using Web Browser (for quick testing)
```bash
flutter run -d chrome
```

### Step 6: Test the App

1. **Signup Flow:**
   - App should open on Login screen
   - Click "Sign Up"
   - Fill in: Name, Email, Password (min 8 chars, 1 uppercase, 1 number)
   - Click "Create Account"
   - Should auto-login and show Dashboard

2. **Login Flow:**
   - Use credentials created during signup
   - Click "Login"
   - Should show Dashboard

3. **Dashboard:**
   - See location bar at top
   - See search bar
   - Scroll through categories
   - View product grid with prices
   - Navigate between Home, Cart, Orders, Profile tabs

4. **Profile:**
   - Click Profile tab
   - See your name and email
   - Click "Logout" to test logout functionality

## 📁 Project Structure

```
lib/
├── main.dart                    # App entry point
├── screens/
│   ├── auth/
│   │   ├── login_screen.dart    # Login UI
│   │   └── signup_screen.dart   # Signup UI
│   └── dashboard/
│       ├── dashboard_screen.dart         # Main dashboard
│       └── components/
│           ├── top_bar.dart              # Location & search
│           ├── category_slider.dart      # Category chips
│           ├── product_card.dart         # Product card widget
│           └── product_grid.dart         # Grid of products
├── widgets/
│   ├── custom_text_field.dart   # Reusable input field
│   └── custom_button.dart       # Reusable button
├── providers/
│   └── auth_provider.dart       # Auth state management
├── models/
│   ├── user_model.dart          # User data model
│   └── product_model.dart       # Product data model
├── services/
│   └── auth_service.dart        # Firebase auth logic
├── theme/
│   ├── app_theme.dart           # Material 3 theme
│   └── app_colors.dart          # Color palette
└── routes/
    └── app_router.dart          # Navigation setup
```

## 🎨 Design System

### Colors
- **Primary Yellow:** `#FFE55C` (Blinkit signature)
- **Primary Green:** `#0C831F` (CTA buttons)
- **Black:** `#000000` (Text)
- **Grey Shades:** Light, Medium, Dark

### Typography
- **Font Family:** Poppins (Google Fonts)
- **Display:** Bold, 24-32px
- **Title:** SemiBold, 16-20px
- **Body:** Regular, 14-16px

## 🔧 Common Commands

```bash
# Get dependencies
flutter pub get

# Run app
flutter run

# Run on specific device
flutter run -d <device-id>

# Build APK (Android)
flutter build apk

# Build iOS
flutter build ios

# Clean build
flutter clean

# Check for issues
flutter doctor

# Hot reload (press 'r' in terminal while app is running)
# Hot restart (press 'R' in terminal)
```

## 🐛 Troubleshooting

### Issue: "Firebase not initialized"
**Solution:** Make sure you ran `flutterfire configure` and the `firebase_options.dart` file exists.

### Issue: "Package not found"
**Solution:** Run `flutter pub get` to install dependencies.

### Issue: "No devices found"
**Solution:** 
- For Android: Start an emulator in Android Studio
- For iOS: Open Simulator
- For Physical device: Enable USB debugging and check connection

### Issue: "Gradle build failed" (Android)
**Solution:**
- Open `android/app/build.gradle`
- Check `minSdkVersion` is at least 21
- Run `flutter clean` then `flutter run`

### Issue: "CocoaPods error" (iOS)
**Solution:**
```bash
cd ios
pod install
cd ..
flutter run
```

## 📊 Firebase Rules (Security)

Once you're ready to deploy, update Firestore rules:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

## 🚀 Next Steps (Phase 2+)

- [ ] Google Sign-In integration
- [ ] Add to cart functionality
- [ ] Cart management
- [ ] Checkout flow
- [ ] Payment integration (Razorpay/Stripe)
- [ ] Order tracking
- [ ] Push notifications
- [ ] Admin panel

## 📝 Notes

- Currently using **static product data** - Phase 2 will fetch from Firestore
- Firebase is configured but you need to run `flutterfire configure` first
- Google Sign-In will be added in Phase 2
- Test mode Firestore rules are permissive - update for production

## 🤝 Support

For Flutter help:
- Official Docs: https://docs.flutter.dev/
- Flutter Community: https://flutter.dev/community

For Firebase help:
- Firebase Docs: https://firebase.google.com/docs
- FlutterFire: https://firebase.flutter.dev/

---

**Built with ❤️ using Flutter & Firebase**
