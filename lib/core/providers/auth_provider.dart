import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api/auth_api.dart';
import '../api/mock_auth_api.dart';
import '../models/auth_user.dart';
import '../repositories/auth_repository.dart';

/// Simple auth state model
class AuthState {
  final AuthUser? user;
  final bool loading;
  final String? error;

  AuthState({this.user, this.loading = false, this.error});

  AuthState copyWith({AuthUser? user, bool? loading, String? error}) {
    return AuthState(
      user: user ?? this.user,
      loading: loading ?? this.loading,
      error: error,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repo;

  AuthNotifier(this._repo) : super(AuthState(loading: true)) {
    _initialize();
  }

  Future<void> _initialize() async {
    final current = await _repo.getCurrentUser();
    state = AuthState(user: current, loading: false);
  }

  Future<void> signInWithGoogle() async {
    state = state.copyWith(loading: true);
    try {
      final user = await _repo.signInWithGoogle();
      state = AuthState(user: user, loading: false);
    } catch (e) {
      state = AuthState(user: null, loading: false, error: e.toString());
    }
  }

  Future<void> signInWithEmail(String email, String password) async {
    state = state.copyWith(loading: true);
    try {
      final user = await _repo.signInWithEmail(email: email, password: password);
      state = AuthState(user: user, loading: false);
    } catch (e) {
      state = AuthState(user: null, loading: false, error: e.toString());
    }
  }

  Future<void> signOut() async {
    state = state.copyWith(loading: true);
    await _repo.signOut();
    state = AuthState(user: null, loading: false);
  }
}

/// Provide a MockAuthApi by default so the app runs without backend.
final defaultMockAuthApiProvider = Provider<AuthApi>((_) => MockAuthApi());

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final api = ref.watch(defaultMockAuthApiProvider);
  return AuthRepository(api: api);
});

final authNotifierProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return AuthNotifier(repo);
});
