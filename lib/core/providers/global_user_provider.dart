import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/models/heplink_user.dart';
import 'heplink_user_provider.dart';

// Global current user provider - tüm uygulama bu provider'ı kullanacak
final globalCurrentUserProvider = StateNotifierProvider<GlobalUserNotifier, HeplinkUser?>((ref) {
  final mockUsers = ref.read(mockUsersProvider);
  return GlobalUserNotifier(mockUsers.first); // Default olarak free user
});

class GlobalUserNotifier extends StateNotifier<HeplinkUser?> {
  GlobalUserNotifier(HeplinkUser? initialUser) : super(initialUser);

  void switchUser(HeplinkUser user) {
    state = user;
  }

  void logout() {
    state = null;
  }

  bool get isLoggedIn => state != null;
  
  HeplinkUser? get currentUser => state;
}