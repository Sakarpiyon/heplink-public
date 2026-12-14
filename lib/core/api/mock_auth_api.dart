import 'dart:async';

import 'auth_api.dart';
import '../models/auth_user.dart';

class MockAuthApi implements AuthApi {
  AuthUser? _current;

  @override
  Future<AuthUser?> getCurrentUser() async {
    // Simulate small delay
    await Future.delayed(const Duration(milliseconds: 200));
    return _current;
  }

  @override
  Future<AuthUser?> signInWithEmail({required String email, required String password}) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _current = AuthUser(id: 'mock-${email.hashCode}', email: email, displayName: email.split('@').first);
    return _current;
  }

  @override
  Future<AuthUser?> signInWithGoogle() async {
    await Future.delayed(const Duration(milliseconds: 400));
    _current = AuthUser(id: 'google-mock-123', email: 'google.user@example.com', displayName: 'Google User');
    return _current;
  }

  @override
  Future<void> signOut() async {
    await Future.delayed(const Duration(milliseconds: 100));
    _current = null;
  }
}
