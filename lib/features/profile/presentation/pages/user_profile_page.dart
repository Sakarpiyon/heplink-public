import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/models/heplink_user.dart';
import '../../../../shared/models/user_type.dart';
import '../../../../core/providers/heplink_user_provider.dart';
import '../../../../core/providers/global_user_provider.dart';
import '../../../menu/presentation/pages/content_management_page.dart';
import '../../../menu/presentation/pages/all_profiles_page.dart';
import '../../../../shared/widgets/user_type_card.dart';
import '../../../social/presentation/pages/followers_page.dart';

class UserProfilePage extends ConsumerWidget {
  const UserProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(globalCurrentUserProvider);
    final theme = Theme.of(context);

    if (currentUser == null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.person_off, size: 64),
              const SizedBox(height: 16),
              Text('Kullanıcı bulunamadı', style: theme.textTheme.titleMedium),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => _showUserSwitcher(context),
                child: const Text('Kullanıcı Seç'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(currentUser.displayName),
        actions: [
          IconButton(
            icon: const Icon(Icons.swap_horiz),
            onPressed: () => _showUserSwitcher(context),
            tooltip: 'Kullanıcı Değiştir',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16,16,16,120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header
            _buildProfileHeader(currentUser, theme),
            
            const SizedBox(height: 24),
            
            // Membership Info
            _buildMembershipCard(currentUser, theme, context),
            
            const SizedBox(height: 24),
            
            // Features & Permissions
            _buildFeaturesSection(currentUser, theme),
            
            const SizedBox(height: 24),
            
            // User Type Specific Sections
            ..._buildUserTypeSpecificSections(currentUser, theme, context),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(HeplinkUser user, ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: theme.colorScheme.primaryContainer,
                  child: user.profileImageUrl != null
                      ? ClipOval(child: Image.network(user.profileImageUrl!))
                      : Icon(
                          Icons.person,
                          size: 30,
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.displayName,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        user.userType.displayName,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      if (user.isProfilePublic)
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.secondaryContainer,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'Herkese Açık',
                            style: theme.textTheme.labelSmall,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            
            if (user.bio != null) ...[
              const SizedBox(height: 12),
              Text(
                user.bio!,
                style: theme.textTheme.bodyMedium,
              ),
            ],
            
            if (user.socialLinks.isNotEmpty) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: user.socialLinks.entries.map((entry) => 
                  Chip(
                    label: Text(entry.key.toUpperCase()),
                    avatar: const Icon(Icons.link, size: 16),
                  ),
                ).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildMembershipCard(HeplinkUser user, ThemeData theme, BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.card_membership, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  'Üyelik Bilgileri',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            Text(
              user.membershipInfo,
              style: theme.textTheme.bodyLarge,
            ),
            
            if (user.membershipExpiryDate != null) ...[
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: _calculateMembershipProgress(user.membershipExpiryDate!),
                backgroundColor: theme.colorScheme.surfaceContainer,
              ),
            ],
            
            const SizedBox(height: 16),
            
            if (user.userType != UserType.adminFull && user.userType != UserType.adminModerator)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    final message = user.canUpgrade 
                        ? 'Paket yükseltme özelliği yakında!'
                        : user.needsRenewal 
                            ? 'Paket yenileme özelliği yakında!'
                            : 'Paket yönetimi yakında!';
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(message)),
                    );
                  },
                  icon: Icon(user.canUpgrade ? Icons.upgrade : Icons.refresh),
                  label: Text(user.upgradeButtonText),
                  style: user.needsRenewal 
                      ? ElevatedButton.styleFrom(
                          backgroundColor: theme.colorScheme.error,
                          foregroundColor: theme.colorScheme.onError,
                        )
                      : null,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturesSection(HeplinkUser user, ThemeData theme) {
    final features = user.availableFeatures;
    final restrictions = user.restrictions;
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Özellikler & Kısıtlamalar',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            if (features.isNotEmpty) ...[
              Text(
                '✅ İzinler',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              ...features.map((feature) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle, color: Colors.green, size: 16),
                    const SizedBox(width: 8),
                    Expanded(child: Text(feature, style: theme.textTheme.bodySmall)),
                  ],
                ),
              )),
            ],
            
            if (restrictions.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                '⚠️ Kısıtlamalar',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              ...restrictions.map((restriction) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  children: [
                    const Icon(Icons.remove_circle, color: Colors.orange, size: 16),
                    const SizedBox(width: 8),
                    Expanded(child: Text(restriction, style: theme.textTheme.bodySmall)),
                  ],
                ),
              )),
            ],
          ],
        ),
      ),
    );
  }

  List<Widget> _buildUserTypeSpecificSections(HeplinkUser user, ThemeData theme, BuildContext context) {
    final sections = <Widget>[];
    
    // Stats section for creators and admins
    if (user.canViewLinkStats) {
      sections.add(_buildStatsCard(user, theme, context));
      sections.add(const SizedBox(height: 16));
    }
    
    // Followers section for paid followers and creators
    if (user.canFollowCreators || user.followerCount > 0) {
      sections.add(_buildFollowersCard(user, theme, context));
      sections.add(const SizedBox(height: 16));
    }
    
    // Admin tools
    if (user.canViewAllProfiles) {
      sections.add(_buildAdminToolsCard(user, theme, context));
    }
    
    return sections;
  }

  Widget _buildStatsCard(HeplinkUser user, ThemeData theme, BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.analytics, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  'İstatistikler',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: _buildStatItem('Toplam Tık', '${user.totalClicks}', theme),
                ),
                Expanded(
                  child: _buildStatItem('Takipçi', '${user.followerCount}', theme),
                ),
                if (user.followingCount > 0)
                  Expanded(
                    child: _buildStatItem('Takip', '${user.followingCount}', theme),
                  ),
              ],
            ),
            
            if (user.canExportReports) ...[
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Rapor dışa aktarma özelliği yakında!')),
                    );
                  },
                  icon: const Icon(Icons.download),
                  label: const Text('Raporu İndir'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildFollowersCard(HeplinkUser user, ThemeData theme, BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.people, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  user.canFollowCreators ? 'Takip Edilenler' : 'Takipçiler',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            Text(
              user.canFollowCreators 
                  ? '${user.followingCount} içerik üreticisi takip ediliyor'
                  : '${user.followerCount} takipçi',
              style: theme.textTheme.bodyMedium,
            ),
            
            const SizedBox(height: 12),
            
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => FollowersPage(
                        userId: user.id,
                        title: user.canFollowCreators ? 'Takip Ettiklerin' : 'Takipçilerin',
                        isFollowersPage: !user.canFollowCreators,
                      ),
                    ),
                  );
                },
                child: Text(user.canFollowCreators ? 'Takip Listesi' : 'Takipçi Listesi'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdminToolsCard(HeplinkUser user, ThemeData theme, BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.admin_panel_settings, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  'Yönetici Araçları',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (user.canViewAllProfiles)
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const AllProfilesPage()),
                      );
                    },
                    icon: const Icon(Icons.people),
                    label: const Text('Tüm Profiller'),
                  ),
                if (user.canDeleteContent)
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const ContentManagementPage()),
                      );
                    },
                    icon: const Icon(Icons.delete),
                    label: const Text('İçerik Yönetimi'),
                  ),
                if (user.canModifyMemberships)
                  ElevatedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Üyelik yönetimi sayfası yakında')));
                    },
                    icon: const Icon(Icons.card_membership),
                    label: const Text('Üyelik Yönetimi'),
                  ),
                ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Geri bildirimler sayfası yakında')));
                  },
                  icon: const Icon(Icons.feedback),
                  label: const Text('Geri Bildirimler'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, ThemeData theme) {
    return Column(
      children: [
        Text(
          value,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.primary,
          ),
        ),
        Text(
          label,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }

  double _calculateMembershipProgress(DateTime expiryDate) {
    final now = DateTime.now();
    final start = now.subtract(const Duration(days: 30)); // Assume 30-day membership
    final total = expiryDate.difference(start).inDays;
    final remaining = expiryDate.difference(now).inDays;
    
    if (total <= 0 || remaining <= 0) return 0.0;
    return (total - remaining) / total;
  }

  void _showUserSwitcher(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const UserSwitcher(),
      ),
    );
  }
}