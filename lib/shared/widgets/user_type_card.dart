import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/models/heplink_user.dart';
import '../../shared/models/user_type.dart';
import '../../core/providers/heplink_user_provider.dart';
import '../../core/providers/global_user_provider.dart';

class UserTypeCard extends ConsumerWidget {
  final HeplinkUser user;
  final VoidCallback? onTap;

  const UserTypeCard({
    super.key,
    required this.user,
    this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    
    return Card(
      margin: const EdgeInsets.all(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildUserIcon(user.userType),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.displayName,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          user.userType.displayName,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _buildStatusBadge(user.membershipStatus, theme),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Membership info
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: theme.colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  user.membershipInfo,
                  style: theme.textTheme.bodySmall,
                ),
              ),
              
              const SizedBox(height: 12),
              
              // Key features
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: _buildFeatureChips(user, theme),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserIcon(UserType userType) {
    IconData icon;
    Color color;
    
    switch (userType) {
      case UserType.followerFree:
        icon = Icons.person_outline;
        color = Colors.grey;
        break;
      case UserType.followerPaid:
        icon = Icons.person;
        color = Colors.blue;
        break;
      case UserType.creatorStandard:
        icon = Icons.create_outlined;
        color = Colors.orange;
        break;
      case UserType.creatorPro:
        icon = Icons.create;
        color = Colors.purple;
        break;
      case UserType.adminFull:
        icon = Icons.admin_panel_settings;
        color = Colors.red;
        break;
      case UserType.adminModerator:
        icon = Icons.security;
        color = Colors.indigo;
        break;
    }
    
    return CircleAvatar(
      backgroundColor: color.withOpacity(0.2),
      child: Icon(icon, color: color),
    );
  }

  Widget _buildStatusBadge(MembershipStatus status, ThemeData theme) {
    Color color;
    switch (status) {
      case MembershipStatus.active:
        color = Colors.green;
        break;
      case MembershipStatus.expired:
        color = Colors.red;
        break;
      case MembershipStatus.suspended:
        color = Colors.orange;
        break;
      case MembershipStatus.cancelled:
        color = Colors.grey;
        break;
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        status.displayName,
        style: theme.textTheme.labelSmall?.copyWith(
          color: Colors.white,
          fontSize: 10,
        ),
      ),
    );
  }

  List<Widget> _buildFeatureChips(HeplinkUser user, ThemeData theme) {
    final features = <String>[];
    
    if (user.canCreateLinks) {
      if (user.userType.maxActiveLinks == -1) {
        features.add('∞ Link');
      } else {
        features.add('${user.userType.maxActiveLinks} Link');
      }
    }
    
    if (user.canFollowCreators) features.add('Takip');
    if (user.canSendNotifications) features.add('Bildirim');
    if (user.canViewAllLinkStats) features.add('İstatistik');
    if (user.canExportReports) features.add('Rapor');
    if (user.isProfilePublic) features.add('Herkese Açık');
    if (user.canDeleteContent) features.add('Silme Yetkisi');
    
    return features.take(4).map((feature) => Chip(
      label: Text(feature),
      labelStyle: theme.textTheme.labelSmall,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
    )).toList();
  }
}

class UserSwitcher extends ConsumerWidget {
  const UserSwitcher({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mockUsers = ref.watch(mockUsersProvider);
    final currentUser = ref.watch(globalCurrentUserProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kullanıcı Tipleri Test'),
        backgroundColor: theme.colorScheme.surfaceContainer,
      ),
      body: Column(
        children: [
          if (currentUser != null) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: theme.colorScheme.primaryContainer,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Aktif Kullanıcı',
                    style: theme.textTheme.labelMedium,
                  ),
                  Text(
                    '${currentUser.displayName} (${currentUser.userType.displayName})',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
          ],
          
          Expanded(
            child: ListView.builder(
              itemCount: mockUsers.length,
              itemBuilder: (context, index) {
                final user = mockUsers[index];
                return UserTypeCard(
                  user: user,
                  onTap: () {
                    ref.read(globalCurrentUserProvider.notifier).switchUser(user);
                    Navigator.of(context).pop();
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}