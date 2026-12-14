import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../shared/models/user_model.dart' show UserTier;

enum UserType { follower, creator }

enum SubscriptionTier {
  followerFree,
  followerPremium,
  creatorStandard,
  creatorPro,
}

class UserState extends Equatable {
  const UserState({
    required this.userId,
    required this.userType,
    required this.subscription,
  });

  final String userId;
  final UserType userType;
  final SubscriptionTier subscription;

  bool get isCreator => userType == UserType.creator;
  bool get isPremiumFollower => subscription == SubscriptionTier.followerPremium;
  bool get isCreatorPro => subscription == SubscriptionTier.creatorPro;
  bool get canViewFollowerPackages => !isCreator;
  bool get canViewCreatorPackages => true;
  bool get canAccessCreatorMenus => isCreator;
  bool get canFollowCreators => isPremiumFollower || isCreatorPro;
  bool get canOpenLinksDirectly => isPremiumFollower || isCreatorPro;
  bool get showsAdBeforeLinks => !canOpenLinksDirectly;

  UserState copyWith({
    String? userId,
    UserType? userType,
    SubscriptionTier? subscription,
  }) {
    return UserState(
      userId: userId ?? this.userId,
      userType: userType ?? this.userType,
      subscription: subscription ?? this.subscription,
    );
  }

  UserTier get tier {
    switch (subscription) {
      case SubscriptionTier.followerPremium:
      case SubscriptionTier.creatorPro:
        return UserTier.premium;
      case SubscriptionTier.followerFree:
      case SubscriptionTier.creatorStandard:
        return UserTier.freemium;
    }
  }

  String get membershipId {
    switch (subscription) {
      case SubscriptionTier.followerFree:
        return 'follower-free';
      case SubscriptionTier.followerPremium:
        return 'follower-premium';
      case SubscriptionTier.creatorStandard:
        return 'creator-standard';
      case SubscriptionTier.creatorPro:
        return 'creator-pro';
    }
  }

  @override
  List<Object?> get props => [userId, userType, subscription];
}

class UserNotifier extends StateNotifier<UserState> {
  UserNotifier()
      : super(
          const UserState(
            userId: 'user-viewer',
            userType: UserType.follower,
            subscription: SubscriptionTier.followerFree,
          ),
        );

  void toggleUserType() {
    if (state.userType == UserType.follower) {
      state = state.copyWith(
        userId: 'creator-elif',
        userType: UserType.creator,
        subscription: SubscriptionTier.creatorStandard,
      );
    } else {
      state = state.copyWith(
        userId: 'user-viewer',
        userType: UserType.follower,
        subscription: SubscriptionTier.followerFree,
      );
    }
  }

  void cycleSubscription() {
    final options = state.userType == UserType.creator
        ? [SubscriptionTier.creatorStandard, SubscriptionTier.creatorPro]
        : [SubscriptionTier.followerFree, SubscriptionTier.followerPremium];
    final currentIndex = options.indexOf(state.subscription);
    final next = options[(currentIndex + 1) % options.length];
    state = state.copyWith(subscription: next);
  }

  void setState(UserState newState) {
    state = newState;
  }
}

final userProvider = StateNotifierProvider<UserNotifier, UserState>((ref) {
  return UserNotifier();
});
