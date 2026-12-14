import 'package:flutter_riverpod/flutter_riverpod.dart';

// Mock user model
class MockUser {
  final String id;
  final String email;
  final String name;
  final String? photoUrl;

  MockUser({
    required this.id,
    required this.email,
    required this.name,
    this.photoUrl,
  });
}

// Mock auth state provider
final mockAuthStateProvider = StateNotifierProvider<MockAuthNotifier, MockUser?>((ref) {
  return MockAuthNotifier();
});

class MockAuthNotifier extends StateNotifier<MockUser?> {
  MockAuthNotifier() : super(null);

  // Google Sign In (Mock)
  Future<bool> signInWithGoogle() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
    
    try {
      state = MockUser(
        id: 'google_user_123',
        email: 'user@example.test',
        name: 'Test User',
        photoUrl: 'https://via.placeholder.com/150',
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // Apple Sign In (Mock)
  Future<bool> signInWithApple() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
    
    try {
      state = MockUser(
        id: 'apple_user_123',
        email: 'user@example.test',
        name: 'Apple User',
        photoUrl: null,
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // Email/Password Sign In (Mock)
  Future<bool> signInWithEmailPassword(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
    
    try {
      state = MockUser(
        id: 'email_user_123',
        email: email,
        name: email.split('@')[0],
        photoUrl: null,
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // Register with Email/Password (Mock)
  Future<bool> registerWithEmailPassword(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
    
    try {
      state = MockUser(
        id: 'new_user_123',
        email: email,
        name: email.split('@')[0],
        photoUrl: null,
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // Reset Password (Mock)
  Future<bool> resetPassword(String email) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
    return true; // Always succeeds in mock
  }

  // Sign Out
  Future<void> signOut() async {
    state = null;
  }

  // Check if user is logged in
  bool get isLoggedIn => state != null;
}