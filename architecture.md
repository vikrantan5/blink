# 🏗️ QuickBasket App Architecture

## Overview

QuickBasket follows a clean, modular architecture using Flutter best practices with Provider for state management and Firebase for backend services.

## Architecture Diagram

```
┌─────────────────────────────────────────────────────────────────┐
│                         PRESENTATION LAYER                       │
│  ┌────────────┐  ┌────────────┐  ┌─────────────┐               │
│  │   Login    │  │   Signup   │  │  Dashboard  │               │
│  │   Screen   │  │   Screen   │  │   Screen    │               │
│  └────────────┘  └────────────┘  └─────────────┘               │
│         │               │               │                        │
│         └───────────────┴───────────────┘                        │
│                         │                                        │
└─────────────────────────┼────────────────────────────────────────┘
                          │
                          ▼
┌─────────────────────────────────────────────────────────────────┐
│                      STATE MANAGEMENT LAYER                      │
│                     (Provider Pattern)                           │
│                                                                  │
│  ┌────────────────────────────────────────────────────────┐    │
│  │              AuthProvider (ChangeNotifier)              │    │
│  │  • user: UserModel?                                     │    │
│  │  • isLoading: bool                                      │    │
│  │  • errorMessage: string?                                │    │
│  │  • signIn(email, password)                              │    │
│  │  • signUp(name, email, password)                        │    │
│  │  • signOut()                                            │    │
│  └────────────────────────────────────────────────────────┘    │
│                         │                                        │
└─────────────────────────┼────────────────────────────────────────┘
                          │
                          ▼
┌─────────────────────────────────────────────────────────────────┐
│                       BUSINESS LOGIC LAYER                       │
│                         (Services)                               │
│                                                                  │
│  ┌────────────────────────────────────────────────────────┐    │
│  │                   AuthService                           │    │
│  │  • signUpWithEmail()                                    │    │
│  │  • signInWithEmail()                                    │    │
│  │  • signOut()                                            │    │
│  │  • getUserData()                                        │    │
│  │  • authStateChanges (Stream)                            │    │
│  └────────────────────────────────────────────────────────┘    │
│                         │                                        │
└─────────────────────────┼────────────────────────────────────────┘
                          │
                          ▼
┌─────────────────────────────────────────────────────────────────┐
│                          DATA LAYER                              │
│                      (Firebase Services)                         │
│                                                                  │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐         │
│  │   Firebase   │  │  Firestore   │  │   Firebase   │         │
│  │     Auth     │  │   Database   │  │   Storage    │         │
│  │              │  │              │  │  (Phase 2+)  │         │
│  └──────────────┘  └──────────────┘  └──────────────┘         │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

## Detailed Component Breakdown

### 1. Presentation Layer (UI)

#### Screens
```
screens/
├── auth/
│   ├── login_screen.dart       # Email/password login
│   └── signup_screen.dart      # User registration
└── dashboard/
    ├── dashboard_screen.dart   # Main app container
    └── components/
        ├── top_bar.dart        # Location & search
        ├── category_slider.dart # Horizontal categories
        ├── product_card.dart   # Individual product
        └── product_grid.dart   # Grid of products
```

**Responsibilities:**
- Display UI components
- Handle user interactions
- Navigate between screens
- Show loading states and errors

#### Widgets (Reusable Components)
```
widgets/
├── custom_text_field.dart  # Styled input field with validation
└── custom_button.dart      # Primary/secondary button styles
```

### 2. State Management Layer

#### Provider Pattern
```dart
// AuthProvider manages authentication state
class AuthProvider extends ChangeNotifier {
  UserModel? _user;           // Current user
  bool _isLoading = false;    // Loading state
  String? _errorMessage;      // Error handling
  
  // Notifies listeners when state changes
  notifyListeners();
}
```

**Flow:**
1. User interacts with UI (e.g., clicks Login)
2. UI calls Provider method (e.g., `authProvider.signIn()`)
3. Provider calls Service
4. Provider updates state
5. Provider calls `notifyListeners()`
6. UI automatically rebuilds with new state

**Why Provider?**
- Simple and intuitive
- Built into Flutter ecosystem
- Less boilerplate than Riverpod
- Perfect for beginners
- Easy to scale

### 3. Business Logic Layer

#### Services
```dart
// AuthService handles all authentication logic
class AuthService {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;
  
  // Pure business logic - no UI concerns
  Future<UserModel?> signUpWithEmail({...}) async {
    // 1. Create user in Firebase Auth
    // 2. Store user data in Firestore
    // 3. Return UserModel
  }
}
```

**Separation of Concerns:**
- Services don't know about UI
- Services don't manage state
- Services only handle business logic
- Services can be easily unit tested

### 4. Data Layer

#### Firebase Services

**Firebase Auth:**
```
Purpose: User authentication
Used for:
- Email/password signup
- Email/password login
- User session management
- Password reset (Phase 2)
```

**Cloud Firestore:**
```
Purpose: NoSQL database
Collections:
- users/          # User profiles
- products/       # Product catalog (Phase 2)
- orders/         # User orders (Phase 3)
- cart/           # Shopping cart (Phase 2)
```

**Firebase Storage:** (Phase 2+)
```
Purpose: File storage
Used for:
- Product images
- User avatars
```

## Data Flow

### Authentication Flow

```
┌──────────────┐
│ Login Screen │
└──────┬───────┘
       │ User enters email/password
       ▼
┌──────────────┐
│ AuthProvider │
└──────┬───────┘
       │ signIn(email, password)
       ▼
┌──────────────┐
│ AuthService  │
└──────┬───────┘
       │ signInWithEmailAndPassword()
       ▼
┌──────────────┐
│ Firebase Auth│
└──────┬───────┘
       │ Returns User
       ▼
┌──────────────┐
│ Firestore    │ Fetch user data
└──────┬───────┘
       │ Returns UserModel
       ▼
┌──────────────┐
│ AuthProvider │ Updates state, notifies listeners
└──────┬───────┘
       │ State changed
       ▼
┌──────────────┐
│ Dashboard    │ User sees home screen
└──────────────┘
```

### Navigation Flow

```
┌──────────────┐
│  App Launch  │
└──────┬───────┘
       │
       ▼
┌──────────────┐
│  GoRouter    │ Checks AuthProvider.isAuthenticated
└──────┬───────┘
       │
       ├─ Not Authenticated ──────────┐
       │                              │
       ▼                              ▼
┌──────────────┐              ┌──────────────┐
│ Login Screen │◄────────────►│Signup Screen │
└──────┬───────┘              └──────────────┘
       │
       │ User logs in
       ▼
┌──────────────┐
│ Dashboard    │
│ (4 Tabs)     │
├──────────────┤
│ • Home       │◄─── Default tab
│ • Cart       │
│ • Orders     │
│ • Profile    │
└──────────────┘
```

## File Organization

```
lib/
├── main.dart                 # App entry point, Firebase init
│
├── models/                   # Data models
│   ├── user_model.dart       # User data structure
│   └── product_model.dart    # Product data structure
│
├── providers/                # State management
│   └── auth_provider.dart    # Authentication state
│
├── services/                 # Business logic
│   └── auth_service.dart     # Auth operations
│
├── screens/                  # UI screens
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── signup_screen.dart
│   └── dashboard/
│       ├── dashboard_screen.dart
│       └── components/
│           ├── top_bar.dart
│           ├── category_slider.dart
│           ├── product_card.dart
│           └── product_grid.dart
│
├── widgets/                  # Reusable widgets
│   ├── custom_text_field.dart
│   └── custom_button.dart
│
├── routes/                   # Navigation
│   └── app_router.dart       # GoRouter configuration
│
└── theme/                    # Styling
    ├── app_theme.dart        # Material theme
    └── app_colors.dart       # Color palette
```

## Design Patterns Used

### 1. Provider Pattern (State Management)
```dart
// Provider
class AuthProvider extends ChangeNotifier {
  // State changes trigger UI updates
}

// Consumer
Consumer<AuthProvider>(
  builder: (context, authProvider, child) {
    return Text(authProvider.user.name);
  }
)
```

### 2. Repository Pattern (Data Access)
```dart
// Service acts as repository
class AuthService {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;
  
  // All data access goes through service
}
```

### 3. Model-View Pattern
```dart
// Model (Data structure)
class UserModel {
  final String uid;
  final String name;
  final String email;
}

// View (UI)
class LoginScreen extends StatelessWidget {
  // Only handles display and user interaction
}
```

### 4. Singleton Pattern (Services)
```dart
// Firebase instances are singletons
final FirebaseAuth _auth = FirebaseAuth.instance;
final FirebaseFirestore _firestore = FirebaseFirestore.instance;
```

## Security Architecture

### Authentication Flow
```
1. User enters credentials
2. Client validates format
3. Client sends to Firebase Auth
4. Firebase verifies credentials
5. Firebase returns auth token
6. Token stored securely by Firebase SDK
7. Token auto-refreshed by SDK
```

### Data Access Control
```
Firestore Security Rules:
┌─────────────────────────────────────┐
│ User can only read/write own data  │
│                                     │
│ match /users/{userId} {             │
│   allow read, write:                │
│     if request.auth.uid == userId   │
│ }                                   │
└─────────────────────────────────────┘
```

## Performance Considerations

### 1. Image Loading
```dart
// Using CachedNetworkImage for product images
CachedNetworkImage(
  imageUrl: product.imageUrl,
  // Caches images locally
  // Reduces network calls
  // Faster subsequent loads
)
```

### 2. Lazy Loading
```dart
// Products loaded on demand
GridView.builder(
  // Only builds visible items
  // Efficient memory usage
)
```

### 3. State Management
```dart
// Provider only rebuilds affected widgets
Consumer<AuthProvider>(
  // Only this widget rebuilds on state change
  // Other parts of UI remain unchanged
)
```

### 4. Firebase Offline Persistence
```dart
// Firestore caches data locally
FirebaseFirestore.instance.settings = Settings(
  persistenceEnabled: true,
  // Data available offline
  // Auto-syncs when online
);
```

## Scalability Plan

### Phase 1 (Current)
- ✅ Email/password auth
- ✅ Static product display
- ✅ Basic navigation

### Phase 2 (Next)
- 🔄 Google Sign-In
- 🔄 Real product data from Firestore
- 🔄 Add to cart functionality
- 🔄 Cart state management

### Phase 3 (Future)
- ⏳ Checkout flow
- ⏳ Payment integration
- ⏳ Order tracking
- ⏳ Push notifications

### Phase 4 (Advanced)
- ⏳ Admin panel
- ⏳ Real-time inventory
- ⏳ Analytics dashboard
- ⏳ Multi-tenant support

## Testing Strategy

### Unit Tests
```dart
// Test business logic in services
test('signIn with valid credentials', () async {
  final result = await authService.signIn(...);
  expect(result, isNotNull);
});
```

### Widget Tests
```dart
// Test UI components
testWidgets('Login button submits form', (tester) async {
  await tester.pumpWidget(LoginScreen());
  await tester.tap(find.byType(CustomButton));
  // Verify behavior
});
```

### Integration Tests
```dart
// Test complete flows
testWidgets('Complete authentication flow', (tester) async {
  // 1. Launch app
  // 2. Fill login form
  // 3. Submit
  // 4. Verify dashboard shown
});
```

## Error Handling

### Levels of Error Handling

1. **UI Level:**
   ```dart
   // Show user-friendly messages
   ScaffoldMessenger.of(context).showSnackBar(
     SnackBar(content: Text('Login failed')),
   );
   ```

2. **Provider Level:**
   ```dart
   // Catch and set error state
   try {
     await _authService.signIn(...);
   } catch (e) {
     _errorMessage = e.toString();
     notifyListeners();
   }
   ```

3. **Service Level:**
   ```dart
   // Handle Firebase exceptions
   try {
     await _auth.signInWithEmailAndPassword(...);
   } on FirebaseAuthException catch (e) {
     throw _handleAuthException(e);
   }
   ```

## Deployment Architecture

```
Development Environment
    ↓ (flutter build)
Release Build (APK/IPA)
    ↓ (upload)
┌───────────────────────────────┐
│    App Distribution           │
│  • Google Play Store          │
│  • Apple App Store            │
│  • Firebase App Distribution  │
└───────────────────────────────┘
    ↓ (user downloads)
User Device
    ↓ (connects to)
┌───────────────────────────────┐
│    Firebase Backend           │
│  • Authentication             │
│  • Firestore Database         │
│  • Cloud Storage              │
│  • Cloud Functions            │
└───────────────────────────────┘
```

## Summary

This architecture provides:
- ✅ Clear separation of concerns
- ✅ Easy to test
- ✅ Simple to understand
- ✅ Scalable for future features
- ✅ Follows Flutter best practices
- ✅ Maintainable codebase

**Key Principles:**
1. UI components only handle display
2. Providers manage state
3. Services contain business logic
4. Models represent data structures
5. Firebase handles backend operations
