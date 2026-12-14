// Minimal abstraction for authentication API calls.
// Implementations can use Dio, http, firebase_auth, or mocks.

import '../models/auth_user.dart';

abstract class AuthApi {
  /// Sign in with Google (or native provider). Returns an [AuthUser] on success.
  Future<AuthUser?> signInWithGoogle();

  /// Sign in using email/password. Returns an [AuthUser] on success.
  Future<AuthUser?> signInWithEmail({
    required String email,
    required String password,
  });

  /// Sign out the current user.
  Future<void> signOut();

  /// Returns the currently signed in user (if any).
  Future<AuthUser?> getCurrentUser();
}

// A simple in-memory/mock implementation can be added under a `mock/` folder
// or replaced by a real implementation that uses Dio/firebase/etc.
