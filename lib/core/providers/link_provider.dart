import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/models/user_link.dart';

import '../../shared/models/user_type.dart';

// Mock links provider
final mockLinksProvider = Provider<List<UserLink>>((ref) {
  return [
    UserLink(
      id: 'link1',
      title: 'YouTube Kanalım',
      url: 'https://youtube.com/mychannel',
      creatorId: 'creator_std_1',
      status: LinkStatus.active,
      description: 'En yeni videolarımı buradan takip edebilirsiniz!',
      clickCount: 156,
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
      lastClickedAt: DateTime.now().subtract(const Duration(hours: 2)),
      order: 1,
    ),
    UserLink(
      id: 'link2',
      title: 'Instagram Profilim',
      url: 'https://instagram.com/myprofile',
      creatorId: 'creator_std_1',
      status: LinkStatus.active,
      description: 'Günlük paylaşımlarım için Instagram\'da beni takip edin',
      clickCount: 89,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      lastClickedAt: DateTime.now().subtract(const Duration(minutes: 30)),
      order: 2,
    ),
    UserLink(
      id: 'link3',
      title: 'TikTok Videolarım',
      url: 'https://tiktok.com/@myaccount',
      creatorId: 'creator_std_1',
      status: LinkStatus.inactive,
      description: 'Eğlenceli TikTok içeriklerim',
      clickCount: 234,
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
      lastClickedAt: DateTime.now().subtract(const Duration(days: 1)),
      order: 3,
    ),
    // Pro Creator Links
    UserLink(
      id: 'link4',
      title: 'Kişisel Website',
      url: 'https://procreator.com',
      creatorId: 'creator_pro_1',
      status: LinkStatus.active,
      description: 'Tüm çalışmalarım ve blog yazılarım',
      clickCount: 445,
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      lastClickedAt: DateTime.now().subtract(const Duration(minutes: 15)),
      order: 1,
    ),
    UserLink(
      id: 'link5',
      title: 'Podcast Kanalım',
      url: 'https://spotify.com/mypodcast',
      creatorId: 'creator_pro_1',
      status: LinkStatus.active,
      description: 'Haftalık podcast yayınlarım',
      clickCount: 178,
      createdAt: DateTime.now().subtract(const Duration(days: 12)),
      lastClickedAt: DateTime.now().subtract(const Duration(hours: 1)),
      order: 2,
    ),
    UserLink(
      id: 'link6',
      title: 'Online Kurs',
      url: 'https://udemy.com/mycourse',
      creatorId: 'creator_pro_1',
      status: LinkStatus.active,
      description: 'İçerik üreticiliği kursum',
      clickCount: 67,
      createdAt: DateTime.now().subtract(const Duration(days: 8)),
      lastClickedAt: DateTime.now().subtract(const Duration(hours: 4)),
      order: 3,
    ),
    UserLink(
      id: 'link7',
      title: 'Eski Proje',
      url: 'https://oldproject.com',
      creatorId: 'creator_pro_1',
      status: LinkStatus.deleted,
      description: 'Artık aktif olmayan eski projem',
      clickCount: 234,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      lastClickedAt: DateTime.now().subtract(const Duration(days: 15)),
      order: 4,
    ),
  ];
});

// User links provider
final userLinksProvider = StateNotifierProvider.family<UserLinksNotifier, List<UserLink>, String>((ref, userId) {
  final allLinks = ref.read(mockLinksProvider);
  final userLinks = allLinks.where((link) => link.creatorId == userId).toList();
  return UserLinksNotifier(userLinks);
});

class UserLinksNotifier extends StateNotifier<List<UserLink>> {
  UserLinksNotifier(List<UserLink> initialLinks) : super(initialLinks);

  void addLink(UserLink link) {
    state = [...state, link];
  }

  void updateLink(UserLink updatedLink) {
    state = state.map((link) => link.id == updatedLink.id ? updatedLink : link).toList();
  }

  void deleteLink(String linkId) {
    final link = state.firstWhere((l) => l.id == linkId);
    final deletedLink = link.copyWith(status: LinkStatus.deleted);
    updateLink(deletedLink);
  }

  void toggleLinkStatus(String linkId) {
    final link = state.firstWhere((l) => l.id == linkId);
    final newStatus = link.status == LinkStatus.active ? LinkStatus.inactive : LinkStatus.active;
    final updatedLink = link.copyWith(status: newStatus);
    updateLink(updatedLink);
  }

  void reorderLinks(int oldIndex, int newIndex) {
    final links = List<UserLink>.from(state);
    if (newIndex > oldIndex) {
      newIndex -= 1;
    }
    final link = links.removeAt(oldIndex);
    links.insert(newIndex, link);
    
    // Update order numbers
    final reorderedLinks = links.asMap().entries.map((entry) {
      return entry.value.copyWith(order: entry.key + 1);
    }).toList();
    
    state = reorderedLinks;
  }

  void recoverDeletedLink(String linkId) {
    final link = state.firstWhere((l) => l.id == linkId);
    final recoveredLink = link.copyWith(status: LinkStatus.inactive);
    updateLink(recoveredLink);
  }

  List<UserLink> get activeLinks => state.where((link) => link.status == LinkStatus.active).toList();
  List<UserLink> get inactiveLinks => state.where((link) => link.status == LinkStatus.inactive).toList();
  List<UserLink> get deletedLinks => state.where((link) => link.status == LinkStatus.deleted).toList();
  List<UserLink> get allActiveAndInactive => state.where((link) => link.status != LinkStatus.deleted).toList();

  bool canAddMoreLinks(UserType userType) {
    final activeCount = activeLinks.length;
    final maxLinks = userType.maxActiveLinks;
    return maxLinks == -1 || activeCount < maxLinks;
  }

  String getActiveLinkLimitInfo(UserType userType) {
    final activeCount = activeLinks.length;
    final maxLinks = userType.maxActiveLinks;
    
    if (maxLinks == -1) return 'Sınırsız link ($activeCount aktif)';
    return '$activeCount/$maxLinks aktif link';
  }
}