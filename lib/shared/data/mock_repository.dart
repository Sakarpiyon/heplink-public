import 'package:flutter_riverpod/flutter_riverpod.dart';
// removed unused import: 'package:intl/intl.dart'

import '../models/follow_model.dart';
import '../models/link_model.dart';
import '../models/membership_model.dart';
import '../models/user_model.dart';

final mockRepositoryProvider = Provider<MockRepository>((ref) {
  return MockRepository();
});

class MockRepository {
  MockRepository();

  final List<UserModel> users = [
    UserModel(
      id: 'user-viewer',
      email: 'viewer@example.com',
      username: 'viewer',
      role: UserRole.user,
      tier: UserTier.freemium,
      createdAt: DateTime(2024, 1, 10),
      firstName: 'Merve',
      lastName: 'Yılmaz',
      bio: 'Link avcısı, indirim alarmı.',
      socialLinks: const {'instagram': '@merve'},
    ),
    UserModel(
      id: 'creator-elif',
      email: 'elif@example.com',
      username: 'elifkaya',
      role: UserRole.influencer,
      tier: UserTier.premium,
      createdAt: DateTime(2023, 6, 2),
      firstName: 'Elif',
      lastName: 'Kaya',
      bio: 'Fenomen, moda ve yaşam tarzı içerikleri.',
      socialLinks: const {'instagram': '@elifkaya', 'youtube': 'ElifKayaTV'},
      followerCount: 184000,
      totalClicks: 920000,
      profileImageUrl: 'https://picsum.photos/seed/elif/200/200',
    ),
    UserModel(
      id: 'creator-deniz',
      email: 'deniz@example.com',
      username: 'denizstudio',
      role: UserRole.influencer,
      tier: UserTier.premium,
      createdAt: DateTime(2023, 11, 12),
      firstName: 'Deniz',
      lastName: 'Studio',
      bio: 'Prodüksiyon, ekipman önerileri.',
      socialLinks: const {'youtube': 'DenizStudio'},
      followerCount: 82000,
      totalClicks: 410000,
      profileImageUrl: 'https://picsum.photos/seed/deniz/200/200',
    ),
  ];

  final List<MembershipModel> memberships = [
    MembershipModel(
      id: 'follower-free',
      audience: MembershipAudience.follower,
      tier: MembershipTier.freemium,
      title: 'Freemium',
      description: 'Ad-supported single link access',
      price: 0,
      totalUrl: 3,
      commercial: false,
      status: MembershipStatus.active,
    ),
    MembershipModel(
      id: 'follower-premium',
      audience: MembershipAudience.follower,
      tier: MembershipTier.premium,
      title: 'Follower Premium',
      description: 'Ad-free experience, link history, instant opening',
      price: 59,
      totalUrl: 30,
      commercial: false,
      status: MembershipStatus.active,
    ),
    MembershipModel(
      id: 'creator-standard',
      audience: MembershipAudience.creator,
      tier: MembershipTier.freemium,
      title: 'Creator Standard',
      description: '5 collections, basic analytics',
      price: 129,
      totalUrl: 50,
      commercial: true,
      status: MembershipStatus.active,
    ),
    MembershipModel(
      id: 'creator-pro',
      audience: MembershipAudience.creator,
      tier: MembershipTier.premium,
      title: 'Creator Pro',
      description: 'Unlimited links, advanced reports, team seats',
      price: 219,
      totalUrl: 500,
      commercial: true,
      status: MembershipStatus.active,
    ),
  ];

  final List<UserMembership> userMemberships = [
    UserMembership(
      id: 'member-1',
      membershipId: 'follower-free',
      userId: 'user-viewer',
      isActive: true,
      totalUrl: 3,
      renewalDate: DateTime(2024, 12, 1),
    ),
    UserMembership(
      id: 'member-elif',
      membershipId: 'creator-pro',
      userId: 'creator-elif',
      isActive: true,
      totalUrl: 500,
      renewalDate: DateTime(2024, 11, 15),
    ),
    UserMembership(
      id: 'member-deniz',
      membershipId: 'creator-standard',
      userId: 'creator-deniz',
      isActive: true,
      totalUrl: 50,
      renewalDate: DateTime(2024, 9, 30),
    ),
  ];

  final List<LinkGroupModel> linkGroups = [
    LinkGroupModel(
      id: 'group-campaign',
      userId: 'creator-elif',
      title: 'Kampanyalarım',
      description: 'Haftalık kampanya linkleri',
      displayOrder: 0,
    ),
    LinkGroupModel(
      id: 'group-gear',
      userId: 'creator-deniz',
      title: 'Ekipmanlarım',
      description: 'Prodüksiyon ekipman listesi',
      displayOrder: 0,
    ),
  ];

  final List<LinkModel> links = [
    LinkModel(
      id: 'link-1',
      userId: 'creator-elif',
      linkGroupId: 'group-campaign',
      url: 'https://hikayedekalmasin.com/elif',
      title: 'Elif – Kampanya Linki',
      description: 'Sonbahar stokları burada',
      type: LinkType.website,
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
      totalClicks: 842,
    ),
    LinkModel(
      id: 'link-2',
      userId: 'creator-elif',
      url: 'https://glowup.com/routine',
      title: 'GlowUp Skin Routine',
      description: 'Cilt bakım checklist',
      type: LinkType.product,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      totalClicks: 1204,
    ),
    LinkModel(
      id: 'link-3',
      userId: 'creator-deniz',
      linkGroupId: 'group-gear',
      url: 'https://youtube.com/watch?v=demo',
      title: 'YouTube Setup Turu',
      description: 'Stüdyo ekipman listesi',
      type: LinkType.social,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      totalClicks: 325,
    ),
    LinkModel(
      id: 'link-4',
      userId: 'creator-deniz',
      url: 'https://forms.gle/heplink',
      title: 'Kampanya Formu',
      description: 'İşbirliği talepleri için form',
      type: LinkType.other,
      status: LinkStatus.passive,
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
      totalClicks: 56,
    ),
  ];

  final List<FollowModel> follows = [
    FollowModel(
      followerId: 'user-viewer',
      followedId: 'creator-elif',
      createdAt: DateTime(2024, 2, 14),
    ),
  ];

  UserModel getUserById(String id) {
    return users.firstWhere((user) => user.id == id);
  }

  UserMembership? getUserMembership(String userId) {
    final matches = userMemberships.where((m) => m.userId == userId).toList();
    if (matches.isEmpty) return null;
    return matches.first;
  }

  /// Create a new link for [userId]. Enforces limits for Creator Standard accounts (max 3 links).
  void createLink({
    required String userId,
    String? linkGroupId,
    required String url,
    required String title,
    String? description,
    required LinkType type,
  }) {
    // Determine user's membership
    final membership = userMemberships.firstWhere(
      (m) => m.userId == userId,
      orElse: () => userMemberships.first,
    );

    // If the user is on creator-standard, enforce a 3-link limit
    if (membership.membershipId == 'creator-standard') {
      final existing = links.where((l) => l.userId == userId).length;
      if (existing >= 3) {
        throw Exception('Creator Standard accounts can only have up to 3 links.');
      }
    }

    final newId = 'link-${links.length + 1}';
    links.add(
      LinkModel(
        id: newId,
        userId: userId,
        linkGroupId: linkGroupId,
        url: url,
        title: title,
        description: description,
        type: type,
        createdAt: DateTime.now(),
      ),
    );
  }

  /// Update social links for a user (e.g. instagram/twitter/tiktok)
  void updateUserSocialLinks(String userId, Map<String, String> socialLinks) {
    final idx = users.indexWhere((u) => u.id == userId);
    if (idx < 0) return;
    final existing = users[idx];
    users[idx] = existing.copyWith(socialLinks: socialLinks);
  }

  MembershipModel? getMembershipById(String id) {
    return memberships.firstWhere((m) => m.id == id, orElse: () => memberships.first);
  }

  List<MembershipModel> membershipsForAudience(MembershipAudience audience) {
    return memberships.where((m) => m.audience == audience && m.isActive).toList();
  }

  List<LinkModel> linksForUser(String userId) {
    return links.where((link) => link.userId == userId).toList();
  }

  List<LinkModel> feedLinks() {
    final sorted = [...links];
    sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted;
  }

  List<FollowModel> followsForFollower(String followerId) {
    return follows.where((follow) => follow.followerId == followerId).toList();
  }

  bool isFollowing({required String followerId, required String creatorId}) {
    return follows.any((follow) =>
        follow.followerId == followerId && follow.followedId == creatorId);
  }

  void toggleFollow({required String followerId, required String creatorId}) {
    final index = follows.indexWhere((follow) =>
        follow.followerId == followerId && follow.followedId == creatorId);
    // Debug trace
    // ignore: avoid_print
    print('[MockRepository] toggleFollow called follower=$followerId creator=$creatorId index=$index');
    if (index >= 0) {
      follows.removeAt(index);
      // ignore: avoid_print
      print('[MockRepository] removed follow entry at $index');
    } else {
      follows.add(
        FollowModel(
          followerId: followerId,
          followedId: creatorId,
          createdAt: DateTime.now(),
        ),
      );
      // ignore: avoid_print
      print('[MockRepository] added follow entry for follower=$followerId creator=$creatorId');
    }
  }
}


