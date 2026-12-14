import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../shared/data/mock_repository.dart';
import 'global_user_provider.dart';
import '../../shared/models/link_model.dart';
import '../../shared/models/membership_model.dart';
import '../../shared/models/user_model.dart';
import 'user_provider.dart';

final currentUserIdProvider = Provider<String>((ref) {
  // Prefer the global HeplinkUser (used by UI switches). Fall back to legacy userProvider.
  final global = ref.watch(globalCurrentUserProvider);
  if (global != null) return global.id;
  final session = ref.watch(userProvider);
  return session.userId;
});

final currentUserModelProvider = Provider<UserModel>((ref) {
  final repo = ref.watch(mockRepositoryProvider);
  final session = ref.watch(userProvider);
  final base = repo.getUserById(session.userId);
  return base.copyWith(
    role: session.isCreator ? UserRole.influencer : UserRole.user,
    tier: session.tier,
  );
});

final currentMembershipProvider = Provider<MembershipModel>((ref) {
  final repo = ref.watch(mockRepositoryProvider);
  final session = ref.watch(userProvider);
  final membershipId = session.membershipId;
  return repo.memberships
      .firstWhere((m) => m.id == membershipId, orElse: () => repo.memberships.first);
});

final feedLinksProvider = Provider<List<LinkModel>>((ref) {
  final repo = ref.watch(mockRepositoryProvider);
  return repo.feedLinks();
});

final creatorLinksProvider = Provider.family<List<LinkModel>, String>((ref, creatorId) {
  final repo = ref.watch(mockRepositoryProvider);
  return repo.linksForUser(creatorId);
});

final followManagerProvider = StateNotifierProvider<FollowNotifier, Set<String>>((ref) {
  final repo = ref.watch(mockRepositoryProvider);
  final userId = ref.watch(currentUserIdProvider);
  final initial = repo.followsForFollower(userId).map((f) => f.followedId).toSet();
  return FollowNotifier(repo, userId, initial);
});

class FollowNotifier extends StateNotifier<Set<String>> {
  FollowNotifier(this._repo, this._userId, Set<String> initial)
      : super(initial);

  final MockRepository _repo;
  final String _userId;

  void toggleFollow(String creatorId) {
    // Debug logging to trace follow toggles
    // ignore: avoid_print
    print('[FollowNotifier] toggleFollow called by user=$_userId for creator=$creatorId (before contains=${state.contains(creatorId)})');
    _repo.toggleFollow(followerId: _userId, creatorId: creatorId);
    final newState = {...state};
    if (!newState.remove(creatorId)) {
      newState.add(creatorId);
    }
    state = newState;
    // ignore: avoid_print
    print('[FollowNotifier] new follow state for user=$_userId contains=${state.contains(creatorId)}');
  }

  bool isFollowing(String creatorId) => state.contains(creatorId);
}


