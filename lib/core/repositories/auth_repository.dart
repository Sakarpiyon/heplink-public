import '../api/auth_api.dart';
import '../models/auth_user.dart';

class AuthRepository {
  final AuthApi api;
  AuthRepository({required this.api});

  Future<AuthUser?> signInWithGoogle() => api.signInWithGoogle();
  Future<AuthUser?> signInWithEmail({required String email, required String password}) => api.signInWithEmail(email: email, password: password);
  Future<void> signOut() => api.signOut();
  Future<AuthUser?> getCurrentUser() => api.getCurrentUser();
}
