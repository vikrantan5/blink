import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  // ============ TEST MODE CONFIGURATION ============
  // Set to 'true' to bypass Firebase authentication for testing
  // Set to 'false' when you're ready to use Firebase
  static const bool TEST_MODE = true;
  // =================================================

  final AuthService _authService = AuthService();
  UserModel? _user;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _user != null;

  AuthProvider() {
    if (TEST_MODE) {
      // Create a mock user for testing
      _user = UserModel(
        uid: 'test-user-123',
        name: 'Test User',
        email: 'test@quickbasket.com',
        joinedAt: DateTime.now(),
      );
      notifyListeners();
    } else {
      // Listen to auth state changes (Firebase)
      _authService.authStateChanges.listen((User? firebaseUser) {
        if (firebaseUser != null) {
          _loadUserData(firebaseUser.uid);
        } else {
          _user = null;
          notifyListeners();
        }
      });
    }
  }

  // Load user data from Firestore
  Future<void> _loadUserData(String uid) async {
    _user = await _authService.getUserData(uid);
    notifyListeners();
  }

  // Sign up
  Future<bool> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    if (TEST_MODE) {
      // Mock sign up in test mode
      _isLoading = true;
      notifyListeners();

      await Future.delayed(const Duration(milliseconds: 500)); // Simulate network delay

      _user = UserModel(
        uid: 'test-user-${DateTime.now().millisecondsSinceEpoch}',
        name: name,
        email: email,
        joinedAt: DateTime.now(),
      );
      _isLoading = false;
      notifyListeners();
      return true;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _user = await _authService.signUpWithEmail(
        name: name,
        email: email,
        password: password,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Sign in
  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    if (TEST_MODE) {
      // Mock sign in in test mode
      _isLoading = true;
      notifyListeners();

      await Future.delayed(const Duration(milliseconds: 500)); // Simulate network delay

      _user = UserModel(
        uid: 'test-user-123',
        name: 'Test User',
        email: email,
        joinedAt: DateTime.now(),
      );
      _isLoading = false;
      notifyListeners();
      return true;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _user = await _authService.signInWithEmail(
        email: email,
        password: password,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Sign out
  Future<void> signOut() async {
    if (TEST_MODE) {
      // In test mode, just clear user and show mock user again
      _user = UserModel(
        uid: 'test-user-123',
        name: 'Test User',
        email: 'test@quickbasket.com',
        joinedAt: DateTime.now(),
      );
      notifyListeners();
      return;
    }

    await _authService.signOut();
    _user = null;
    notifyListeners();
  }

  // Clear error message
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
