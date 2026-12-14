import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/models/heplink_user.dart';
import '../../shared/models/user_type.dart';

// Current user provider
final currentUserProvider = StateProvider<HeplinkUser?>((ref) => null);

// Mock users for testing different user types
final mockUsersProvider = Provider<List<HeplinkUser>>((ref) {
  return [
    // Free Follower
    HeplinkUser(
      id: 'user-viewer',
      email: 'free@example.com',
      username: 'user123456', // Will be auto-generated
      userType: UserType.followerFree,
      membershipStatus: MembershipStatus.active,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      packageName: 'Ücretsiz Üye',
    ),
    
    // Paid Follower
    HeplinkUser(
      id: 'user-paid-1',
      email: 'paid@example.com',
      username: 'premiumuser',
      firstName: 'Premium',
      lastName: 'User',
      userType: UserType.followerPaid,
      membershipStatus: MembershipStatus.active,
      createdAt: DateTime.now().subtract(const Duration(days: 60)),
      packageName: 'Premium Üye',
      membershipExpiryDate: DateTime.now().add(const Duration(days: 15)),
      followerCount: 0,
      followingCount: 12,
    ),
    
    // Standard Creator
    HeplinkUser(
      id: 'creator-elif',
      email: 'creator@example.com',
      username: 'CreatorStandard123456', // Auto-generated
      firstName: 'Standard',
      lastName: 'Creator',
      userType: UserType.creatorStandard,
      membershipStatus: MembershipStatus.active,
      createdAt: DateTime.now().subtract(const Duration(days: 90)),
      packageName: 'Standart İçerik Üreticisi',
      bio: 'Merhaba, ben bir standart içerik üreticisiyim.',
      socialLinks: {
        'instagram': 'https://instagram.com/creator',
        'tiktok': 'https://tiktok.com/@creator',
      },
      followerCount: 45,
      totalClicks: 1250,
    ),
    
    // Pro Creator
    HeplinkUser(
      id: 'creator-deniz',
      email: 'procreator@example.com',
      username: 'procreator',
      firstName: 'Pro',
      lastName: 'Creator',
      userType: UserType.creatorPro,
      membershipStatus: MembershipStatus.active,
      createdAt: DateTime.now().subtract(const Duration(days: 120)),
      packageName: 'Pro İçerik Üreticisi',
      membershipExpiryDate: DateTime.now().add(const Duration(days: 45)),
      bio: 'Pro içerik üreticisi olarak size en iyi içerikleri sunuyorum. Takip etmeyi unutmayın!',
      socialLinks: {
        'instagram': 'https://instagram.com/procreator',
        'youtube': 'https://youtube.com/procreator',
        'twitter': 'https://twitter.com/procreator',
        'website': 'https://procreator.com',
      },
      followerCount: 1250,
      followingCount: 0,
      totalClicks: 15600,
      deepLinkUrl: 'https://heplink.com/procreator',
    ),
    
    // Full Admin
    HeplinkUser(
      id: 'admin_full_1',
      email: 'admin@example.test',
      username: 'adminuser',
      firstName: 'Super',
      lastName: 'Admin',
      userType: UserType.adminFull,
      membershipStatus: MembershipStatus.active,
      createdAt: DateTime.now().subtract(const Duration(days: 365)),
      packageName: 'Tam Yetki Admin',
      bio: 'Heplink platform yöneticisi',
      followerCount: 0,
      followingCount: 0,
      totalClicks: 0,
    ),
    
    // Moderator Admin
    HeplinkUser(
      id: 'admin_mod_1',
      email: 'moderator@example.test',
      username: 'moderator',
      firstName: 'Content',
      lastName: 'Moderator',
      userType: UserType.adminModerator,
      membershipStatus: MembershipStatus.active,
      createdAt: DateTime.now().subtract(const Duration(days: 180)),
      packageName: 'Moderasyon Admin',
      bio: 'İçerik moderasyon uzmanı',
      followerCount: 0,
      followingCount: 0,
      totalClicks: 0,
    ),
  ];
});

// Helper to set current user for testing
final userSwitcherProvider = StateNotifierProvider<UserSwitcherNotifier, HeplinkUser?>((ref) {
  final mockUsers = ref.read(mockUsersProvider);
  return UserSwitcherNotifier(mockUsers.first); // Default to free user
});

class UserSwitcherNotifier extends StateNotifier<HeplinkUser?> {
  UserSwitcherNotifier(HeplinkUser initialUser) : super(initialUser);

  void switchToUser(HeplinkUser user) {
    state = user;
  }

  void logout() {
    state = null;
  }
}

// Mock followers provider
final mockFollowersProvider = Provider<List<HeplinkUser>>((ref) {
  return [
    HeplinkUser(id: 'f1', email: 'user1@example.com', username: 'teknoloji_sever', firstName: 'Ahmet', lastName: 'Yılmaz', userType: UserType.followerPaid, membershipStatus: MembershipStatus.active, createdAt: DateTime.now().subtract(const Duration(days: 30))),
    HeplinkUser(id: 'f2', email: 'user2@example.com', username: 'sosyal_medya_gurusu', firstName: 'Ayşe', lastName: 'Demir', userType: UserType.followerPaid, membershipStatus: MembershipStatus.active, createdAt: DateTime.now().subtract(const Duration(days: 45))),
    HeplinkUser(id: 'f3', email: 'user3@example.com', username: 'dijital_nomad', firstName: 'Mehmet', lastName: 'Kaya', userType: UserType.followerFree, membershipStatus: MembershipStatus.active, createdAt: DateTime.now().subtract(const Duration(days: 15))),
    HeplinkUser(id: 'f4', email: 'user4@example.com', username: 'kripto_trader', firstName: 'Fatma', lastName: 'Özkan', userType: UserType.followerPaid, membershipStatus: MembershipStatus.active, createdAt: DateTime.now().subtract(const Duration(days: 60))),
    HeplinkUser(id: 'f5', email: 'user5@example.com', username: 'startup_founder', firstName: 'Emre', lastName: 'Çelik', userType: UserType.creatorStandard, membershipStatus: MembershipStatus.active, createdAt: DateTime.now().subtract(const Duration(days: 90))),
    HeplinkUser(id: 'f6', email: 'user6@example.com', username: 'fitness_trainer', firstName: 'Zeynep', lastName: 'Arslan', userType: UserType.followerPaid, membershipStatus: MembershipStatus.active, createdAt: DateTime.now().subtract(const Duration(days: 25))),
    HeplinkUser(id: 'f7', email: 'user7@example.com', username: 'mutfak_sanati', firstName: 'Hasan', lastName: 'Doğan', userType: UserType.followerFree, membershipStatus: MembershipStatus.active, createdAt: DateTime.now().subtract(const Duration(days: 10))),
    HeplinkUser(id: 'f8', email: 'user8@example.com', username: 'seyahat_bloggeri', firstName: 'Selin', lastName: 'Koç', userType: UserType.followerPaid, membershipStatus: MembershipStatus.active, createdAt: DateTime.now().subtract(const Duration(days: 35))),
    HeplinkUser(id: 'f9', email: 'user9@example.com', username: 'oyun_streamer', firstName: 'Burak', lastName: 'Şen', userType: UserType.creatorPro, membershipStatus: MembershipStatus.active, createdAt: DateTime.now().subtract(const Duration(days: 120))),
    HeplinkUser(id: 'f10', email: 'user10@example.com', username: 'muzik_produser', firstName: 'Elif', lastName: 'Yıldız', userType: UserType.followerPaid, membershipStatus: MembershipStatus.active, createdAt: DateTime.now().subtract(const Duration(days: 50))),
    HeplinkUser(id: 'f11', email: 'user11@example.com', username: 'kitap_kurdu', firstName: 'Oğuz', lastName: 'Avcı', userType: UserType.followerFree, membershipStatus: MembershipStatus.active, createdAt: DateTime.now().subtract(const Duration(days: 20))),
    HeplinkUser(id: 'f12', email: 'user12@example.com', username: 'yazilim_gelistirici', firstName: 'Merve', lastName: 'Polat', userType: UserType.creatorStandard, membershipStatus: MembershipStatus.active, createdAt: DateTime.now().subtract(const Duration(days: 75))),
    HeplinkUser(id: 'f13', email: 'user13@example.com', username: 'sanat_tarihcisi', firstName: 'Cem', lastName: 'Bulut', userType: UserType.followerPaid, membershipStatus: MembershipStatus.active, createdAt: DateTime.now().subtract(const Duration(days: 40))),
    HeplinkUser(id: 'f14', email: 'user14@example.com', username: 'ekonomi_uzman', firstName: 'Deniz', lastName: 'Çakır', userType: UserType.followerFree, membershipStatus: MembershipStatus.active, createdAt: DateTime.now().subtract(const Duration(days: 18))),
    HeplinkUser(id: 'f15', email: 'user15@example.com', username: 'moda_tasarimci', firstName: 'İpek', lastName: 'Özer', userType: UserType.followerPaid, membershipStatus: MembershipStatus.active, createdAt: DateTime.now().subtract(const Duration(days: 55))),
  ];
});

// Follow relationship provider
final followRelationshipProvider = StateNotifierProvider<FollowNotifier, Map<String, List<String>>>((ref) {
  // Map of userId -> list of followed user IDs
  return FollowNotifier({
    'user_paid_1': ['creator_std_1', 'creator_pro_1', 'f5', 'f9'],
    'creator_pro_1': ['f12', 'f9'], // Pro creators can also follow others
    'creator_std_1': [],
    'user_free_1': [],
  });
});

class FollowNotifier extends StateNotifier<Map<String, List<String>>> {
  FollowNotifier(Map<String, List<String>> initialState) : super(initialState);

  void followUser(String followerId, String followedId) {
    final currentFollowing = state[followerId] ?? [];
    if (!currentFollowing.contains(followedId)) {
      state = {
        ...state,
        followerId: [...currentFollowing, followedId],
      };
    }
  }

  void unfollowUser(String followerId, String followedId) {
    final currentFollowing = state[followerId] ?? [];
    state = {
      ...state,
      followerId: currentFollowing.where((id) => id != followedId).toList(),
    };
  }

  List<String> getFollowing(String userId) {
    return state[userId] ?? [];
  }

  List<String> getFollowers(String userId) {
    final followers = <String>[];
    state.forEach((followerId, following) {
      if (following.contains(userId)) {
        followers.add(followerId);
      }
    });
    return followers;
  }

  bool isFollowing(String followerId, String followedId) {
    return state[followerId]?.contains(followedId) ?? false;
  }
}

// User permissions helper
extension UserPermissions on HeplinkUser {
  List<String> get availableFeatures {
    final features = <String>[];
    
    if (canCreateLinks) {
      features.add('Link Oluşturma');
      if (userType.maxActiveLinks == -1) {
        features.add('Sınırsız Link');
      } else {
        features.add('${userType.maxActiveLinks} Aktif Link');
      }
    }
    
    if (canFollowCreators) features.add('İçerik Üreticisi Takibi');
    if (canSendFeedback) features.add('Geri Bildirim Gönderme');
    if (canReceiveFeedback) features.add('Geri Bildirim Alma');
    if (canChooseUsername) features.add('Özel Kullanıcı Adı');
    if (isProfilePublic) features.add('Herkese Açık Profil');
    if (canSeeAllLinkHistory) features.add('Tüm Link Geçmişi');
    if (canSendNotifications) features.add('Bildirim Gönderme');
    if (canViewLinkStats) features.add('Link İstatistikleri');
    if (canViewAllLinkStats) features.add('Tüm İstatistikler');
    if (canExportReports) features.add('Rapor Dışa Aktarma');
    if (canRecoverDeletedLinks) features.add('Silinen Link Kurtarma');
    if (canViewAllProfiles) features.add('Tüm Profilleri Görme');
    if (canDeleteContent) features.add('İçerik Silme');
    if (canModifyMemberships) features.add('Üyelik Yönetimi');
    
    return features;
  }

  List<String> get restrictions {
    final restrictions = <String>[];
    
    if (userType.requiresAdWait) {
      restrictions.add('Link görüntüleme için reklam bekleme');
    }
    
    if (!canChooseUsername) {
      restrictions.add('Otomatik kullanıcı adı');
    }
    
    if (!isProfilePublic) {
      restrictions.add('Profil dışarıya kapalı');
    }
    
    if (userType.maxActiveLinks > 0) {
      restrictions.add('Maksimum ${userType.maxActiveLinks} aktif link');
    }
    
    if (userType.aboutMaxCharacters > 0) {
      restrictions.add('Hakkında: ${userType.aboutMaxCharacters} karakter');
    }
    
    if (!canFollowCreators) {
      restrictions.add('İçerik üreticisi takip edilemez');
    }
    
    if (userType == UserType.creatorStandard) {
      restrictions.add('Sadece Instagram ve TikTok bağlantısı');
      restrictions.add('Tek link istatistiği görüntüleme');
      restrictions.add('24 saat pasiflik kuralı');
    }
    
    return restrictions;
  }
}