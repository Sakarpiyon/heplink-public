import 'package:equatable/equatable.dart';
import 'user_type.dart';

class HeplinkUser extends Equatable {
  const HeplinkUser({
    required this.id,
    required this.email,
    required this.username,
    required this.userType,
    required this.membershipStatus,
    required this.createdAt,
    this.firstName,
    this.lastName,
    this.phone,
    this.bio,
    this.socialLinks = const {},
    this.profileImageUrl,
    this.followerCount = 0,
    this.followingCount = 0,
    this.totalClicks = 0,
    this.isActive = true,
    this.membershipExpiryDate,
    this.packageName,
    this.canReceiveNotifications = true,
    this.canReceiveCreatorNotifications = true,
    this.deepLinkUrl,
    this.lastAdWatchTime,
  });

  final String id;
  final String? firstName;
  final String? lastName;
  final String email;
  final String? phone;
  final String username;
  final UserType userType;
  final MembershipStatus membershipStatus;
  final DateTime createdAt;
  final String? bio;
  final Map<String, String> socialLinks;
  final String? profileImageUrl;
  final int followerCount;
  final int followingCount;
  final int totalClicks;
  final bool isActive;
  final DateTime? membershipExpiryDate;
  final String? packageName;
  final bool canReceiveNotifications;
  final bool canReceiveCreatorNotifications;
  final String? deepLinkUrl;
  final DateTime? lastAdWatchTime;

  String get displayName {
    if (userType == UserType.followerFree && !userType.canChooseUsername) {
      // Auto-generated username for free followers
      return 'User${id.hashCode.abs().toString().padLeft(6, '0')}';
    }
    
    final parts = [firstName, lastName]
        .where((part) => part != null && part.isNotEmpty)
        .map((part) => part!)
        .toList();
    if (parts.isNotEmpty) {
      return parts.join(' ');
    }
    return username;
  }

  String get membershipInfo {
    if (membershipExpiryDate == null) return packageName ?? 'Paket Bilgisi Yok';
    
    final now = DateTime.now();
    final daysLeft = membershipExpiryDate!.difference(now).inDays;
    
    if (daysLeft <= 0) return '${packageName ?? 'Paket'} - Süresi Dolmuş';
    if (daysLeft == 1) return '${packageName ?? 'Paket'} - 1 gün kaldı';
    return '${packageName ?? 'Paket'} - $daysLeft gün kaldı';
  }

  bool get needsRenewal {
    if (membershipExpiryDate == null) return false;
    final now = DateTime.now();
    final daysLeft = membershipExpiryDate!.difference(now).inDays;
    return daysLeft <= 14; // 14 günden az kaldıysa yenileme gerek
  }

  bool get canUpgrade {
    // Ücretsiz kullanıcılar yükseltebilir, ücretliler yenileyebilir
    return userType == UserType.followerFree || userType == UserType.creatorStandard;
  }

  String get upgradeButtonText {
    if (userType == UserType.followerFree) return 'Premium\'a Yükselt';
    if (userType == UserType.creatorStandard) return 'Pro\'ya Yükselt';
    if (needsRenewal) return 'Paketi Yenile';
    return 'Paket Yönetimi';
  }

  bool get isProfilePublic => userType.hasPublicProfile;
  
  bool get canWatchAdsToSkip => userType.requiresAdWait;
  
  int get maxBioLength => userType.aboutMaxCharacters;

  // Permissions
  bool get canCreateLinks => userType.canCreateLinks;
  bool get canFollowCreators => userType.canFollowCreators;
  bool get canSendFeedback => userType.canSendFeedback;
  bool get canReceiveFeedback => userType.canReceiveFeedback;
  bool get canChooseUsername => userType.canChooseUsername;
  bool get canSeeAllLinkHistory => userType.canSeeAllLinkHistory;
  bool get canSendNotifications => userType.canSendNotifications;
  bool get canViewAllProfiles => userType.canViewAllProfiles;
  bool get canDeleteContent => userType.canDeleteContent;
  bool get canModifyMemberships => userType.canModifyMemberships;
  bool get canViewLinkStats => userType.canViewLinkStats;
  bool get canViewAllLinkStats => userType.canViewAllLinkStats;
  bool get canExportReports => userType.canExportReports;
  bool get canRecoverDeletedLinks => userType.canRecoverDeletedLinks;

  HeplinkUser copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? username,
    UserType? userType,
    MembershipStatus? membershipStatus,
    DateTime? createdAt,
    String? bio,
    Map<String, String>? socialLinks,
    String? profileImageUrl,
    int? followerCount,
    int? followingCount,
    int? totalClicks,
    bool? isActive,
    DateTime? membershipExpiryDate,
    String? packageName,
    bool? canReceiveNotifications,
    bool? canReceiveCreatorNotifications,
    String? deepLinkUrl,
    DateTime? lastAdWatchTime,
  }) {
    return HeplinkUser(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      username: username ?? this.username,
      userType: userType ?? this.userType,
      membershipStatus: membershipStatus ?? this.membershipStatus,
      createdAt: createdAt ?? this.createdAt,
      bio: bio ?? this.bio,
      socialLinks: socialLinks ?? this.socialLinks,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      followerCount: followerCount ?? this.followerCount,
      followingCount: followingCount ?? this.followingCount,
      totalClicks: totalClicks ?? this.totalClicks,
      isActive: isActive ?? this.isActive,
      membershipExpiryDate: membershipExpiryDate ?? this.membershipExpiryDate,
      packageName: packageName ?? this.packageName,
      canReceiveNotifications: canReceiveNotifications ?? this.canReceiveNotifications,
      canReceiveCreatorNotifications: canReceiveCreatorNotifications ?? this.canReceiveCreatorNotifications,
      deepLinkUrl: deepLinkUrl ?? this.deepLinkUrl,
      lastAdWatchTime: lastAdWatchTime ?? this.lastAdWatchTime,
    );
  }

  @override
  List<Object?> get props => [
        id,
        firstName,
        lastName,
        email,
        phone,
        username,
        userType,
        membershipStatus,
        createdAt,
        bio,
        socialLinks,
        profileImageUrl,
        followerCount,
        followingCount,
        totalClicks,
        isActive,
        membershipExpiryDate,
        packageName,
        canReceiveNotifications,
        canReceiveCreatorNotifications,
        deepLinkUrl,
        lastAdWatchTime,
      ];
}