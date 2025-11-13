# 🔥 Firebase Configuration Guide

This guide explains how to properly configure Firebase for the QuickBasket app.

## Prerequisites

- Firebase account (Gmail account)
- Flutter project set up
- Firebase CLI and FlutterFire CLI installed

## Step-by-Step Firebase Configuration

### 1. Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "**Add project**"
3. Enter project name: `QuickBasket` (or your choice)
4. Click "Continue"
5. **Disable Google Analytics** for now (you can enable later)
6. Click "Create project"
7. Wait for project creation
8. Click "Continue"

### 2. Configure Firebase for Flutter

#### 2.1 Login to Firebase

Open terminal and run:
```bash
firebase login
```

This opens your browser. Sign in with your Google account.

#### 2.2 Configure FlutterFire

Navigate to your project directory:
```bash
cd /path/to/your/quickbasket-project
```

Run the configuration command:
```bash
flutterfire configure
```

**What happens:**
1. Shows list of your Firebase projects
2. Select "QuickBasket" project
3. Asks which platforms to configure:
   - Use **Space** to select/deselect
   - Use **Arrow keys** to navigate
   - Select: `android`, `ios` (if on macOS), `web` (optional)
4. Press **Enter**

**Output:**
```
✓ Identified 3 platform(s)
✓ Fetched Firebase configuration
✓ Generated lib/firebase_options.dart
✓ Configured android
✓ Configured ios
✓ Configured web
```

#### 2.3 Verify Configuration Files

Check that these files were created:

**✅ lib/firebase_options.dart** (Main config file)
```dart
// This file is auto-generated - DO NOT edit manually
```

**✅ android/app/google-services.json** (Android config)
**✅ ios/Runner/GoogleService-Info.plist** (iOS config - if on macOS)

### 3. Enable Authentication

#### 3.1 Email/Password Authentication

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your "QuickBasket" project
3. Click "**Authentication**" in left sidebar
4. Click "**Get started**"
5. Click "**Sign-in method**" tab
6. Click "**Email/Password**"
7. Toggle **Enable** (first toggle only, not Email link)
8. Click "**Save**"

✅ Now users can sign up with email and password!

#### 3.2 Google Sign-In (Phase 2 - Optional for now)

Will be configured in Phase 2. Skip for now.

### 4. Create Firestore Database

#### 4.1 Initialize Firestore

1. In Firebase Console, click "**Firestore Database**"
2. Click "**Create database**"
3. Select "**Start in test mode**"
   - Test mode allows read/write for 30 days
   - We'll add security rules later
4. Choose **Cloud Firestore location** (closest to you):
   - US: `us-central1`
   - Europe: `europe-west1`
   - Asia: `asia-south1`
5. Click "**Enable**"

Wait for database creation (takes 1-2 minutes).

#### 4.2 Understand the Data Structure

The app creates this structure automatically:

```
quickbasket (Firestore)
└── users (collection)
    └── {userId} (document)
        ├── uid: string
        ├── name: string
        ├── email: string
        └── joinedAt: timestamp
```

**Example:**
```
users
└── abc123def456 (user ID)
    ├── uid: "abc123def456"
    ├── name: "John Doe"
    ├── email: "john@example.com"
    └── joinedAt: "2024-01-15T10:30:00Z"
```

### 5. Configure Firestore Security Rules

#### 5.1 Test Mode Rules (Current - Development)

Currently using test mode (permissive for 30 days):

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.time < timestamp.date(2024, 12, 31);
    }
  }
}
```

#### 5.2 Production Rules (Update before deploying)

Before going live, update to secure rules:

1. Go to Firebase Console → Firestore Database
2. Click "**Rules**" tab
3. Replace with:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      // Users can only read/write their own data
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Products collection (Phase 2)
    match /products/{productId} {
      // Anyone can read products
      allow read: if true;
      // Only admins can write (add admin check later)
      allow write: if false;
    }
    
    // Orders collection (Phase 3)
    match /orders/{orderId} {
      // Users can only read their own orders
      allow read: if request.auth != null && 
                     request.auth.uid == resource.data.userId;
      // Users can create their own orders
      allow create: if request.auth != null && 
                       request.auth.uid == request.resource.data.userId;
      // No updates or deletes for now
      allow update, delete: if false;
    }
  }
}
```

4. Click "**Publish**"

### 6. Verify Configuration

#### 6.1 Test in App

1. Run the app:
   ```bash
   flutter run
   ```

2. Create a test account:
   - Click "Sign Up"
   - Name: Test User
   - Email: test@example.com
   - Password: Test1234

3. Check Firebase Console:
   - Go to Authentication → Users
   - ✅ Should see your test user
   - Go to Firestore Database
   - ✅ Should see `users` collection with your user data

#### 6.2 Check Console for Errors

In your terminal running the app, check for:

✅ **Success:**
```
Firebase initialized successfully
User created: abc123def456
```

❌ **Error:**
```
[ERROR:flutter/runtime/dart_vm_initializer.cc] 
Firebase not initialized
```
→ Run `flutterfire configure` again

### 7. Optional: Firebase Storage Setup (Phase 2+)

For uploading product images in Phase 2:

1. Firebase Console → Storage
2. Click "Get started"
3. Start in test mode
4. Click "Done"

Storage Rules (Development):
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /{allPaths=**} {
      allow read: if true;
      allow write: if request.auth != null;
    }
  }
}
```

### 8. Environment-Specific Configuration (Advanced)

#### 8.1 Development vs Production

Create separate Firebase projects:
- `quickbasket-dev` (Development)
- `quickbasket-prod` (Production)

#### 8.2 Switch Between Environments

```bash
# Configure for dev
flutterfire configure --project=quickbasket-dev

# Configure for prod
flutterfire configure --project=quickbasket-prod
```

## 🔒 Security Best Practices

### ✅ DO:
- Use test mode only during development
- Update to production rules before launching
- Validate data on server side
- Use Firebase Cloud Functions for sensitive operations
- Enable App Check for additional security
- Keep API keys in environment variables

### ❌ DON'T:
- Leave test mode rules in production
- Store sensitive data in Firestore without encryption
- Trust client-side validation only
- Share your `google-services.json` publicly
- Commit Firebase config files to public repos

## 🐛 Troubleshooting

### Error: "No Firebase App '[DEFAULT]' has been created"

**Cause:** Firebase not initialized in app

**Solution:**
1. Check `lib/firebase_options.dart` exists
2. Verify `main.dart` has:
   ```dart
   await Firebase.initializeApp(
     options: DefaultFirebaseOptions.currentPlatform,
   );
   ```
3. Run `flutterfire configure` again

### Error: "google-services.json is missing"

**Cause:** Android configuration incomplete

**Solution:**
```bash
flutterfire configure
# Select android platform
```

Verify file exists: `android/app/google-services.json`

### Error: "API key not valid"

**Cause:** Wrong Firebase project or restricted API key

**Solution:**
1. Firebase Console → Project Settings
2. Check API keys are enabled
3. Under "Restrictions", ensure keys work for your app

### Error: "PERMISSION_DENIED" in Firestore

**Cause:** Security rules blocking access

**Solution:**
1. Check you're logged in (Authentication working)
2. Verify Firestore rules allow access
3. For testing, temporarily use test mode rules

### Firebase functions timeout

**Cause:** Network issues or slow Firebase region

**Solution:**
1. Check internet connection
2. Try different Firebase region
3. Increase timeout in code:
   ```dart
   FirebaseFirestore.instance.settings = Settings(
     persistenceEnabled: true,
     cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
   );
   ```

## 📊 Monitoring & Analytics

### Enable Firebase Analytics (Optional)

1. Firebase Console → Analytics
2. Click "Enable Analytics"
3. In `pubspec.yaml`, add:
   ```yaml
   firebase_analytics: ^10.7.4
   ```
4. In code:
   ```dart
   import 'package:firebase_analytics/firebase_analytics.dart';
   
   FirebaseAnalytics analytics = FirebaseAnalytics.instance;
   await analytics.logEvent(name: 'user_signup');
   ```

### Performance Monitoring

1. Firebase Console → Performance
2. Click "Get started"
3. In `pubspec.yaml`, add:
   ```yaml
   firebase_performance: ^0.9.3+16
   ```

### Crashlytics

1. Firebase Console → Crashlytics
2. Click "Get started"
3. In `pubspec.yaml`, add:
   ```yaml
   firebase_crashlytics: ^3.4.9
   ```

## 📱 Platform-Specific Notes

### Android

**Minimum Requirements:**
- `minSdkVersion`: 21 (Android 5.0)
- `compileSdkVersion`: 33+

Check `android/app/build.gradle`:
```gradle
defaultConfig {
    minSdkVersion 21
    targetSdkVersion 33
}
```

### iOS (macOS only)

**Minimum Requirements:**
- iOS 12.0+
- Xcode 14.0+

Check `ios/Podfile`:
```ruby
platform :ios, '12.0'
```

After configuration, run:
```bash
cd ios
pod install
cd ..
```

### Web

**Enable Firebase for Web:**

1. Firebase Console → Project Settings
2. Scroll to "Your apps" → Click Web icon (</>)
3. Register app
4. Copy configuration
5. Add to `web/index.html`

## 🚀 Next Steps

After successful Firebase setup:

1. ✅ Test authentication flow
2. ✅ Verify Firestore data storage
3. ✅ Check Firebase Console for users
4. 🔄 Proceed to Phase 2 features
5. 🔄 Add Google Sign-In
6. 🔄 Implement cart functionality

## 📚 Additional Resources

- [Firebase Documentation](https://firebase.google.com/docs)
- [FlutterFire Documentation](https://firebase.flutter.dev/)
- [Firebase YouTube Channel](https://www.youtube.com/@Firebase)
- [FlutterFire GitHub](https://github.com/firebase/flutterfire)

---

**Need Help?**
- Firebase Support: https://firebase.google.com/support
- Stack Overflow: Tag `firebase` + `flutter`
- Firebase Discord: https://discord.gg/firebase
