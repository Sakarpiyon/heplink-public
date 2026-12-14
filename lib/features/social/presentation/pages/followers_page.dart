import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/models/heplink_user.dart';
import '../../../../core/providers/heplink_user_provider.dart';
import '../../../../core/providers/global_user_provider.dart';

class FollowersPage extends ConsumerWidget {
  final String userId;
  final String title;
  final bool isFollowersPage; // true for followers, false for following

  const FollowersPage({
    super.key,
    required this.userId,
    required this.title,
    required this.isFollowersPage,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final followNotifier = ref.read(followRelationshipProvider.notifier);
    final mockUsers = ref.watch(mockUsersProvider);
    final mockFollowers = ref.watch(mockFollowersProvider);
    final currentUser = ref.watch(globalCurrentUserProvider);
    final theme = Theme.of(context);

    // Get user IDs based on page type
    List<String> userIds;
    if (isFollowersPage) {
      userIds = followNotifier.getFollowers(userId);
    } else {
      userIds = followNotifier.getFollowing(userId);
    }

    // Get user objects from IDs
    final allUsers = [...mockUsers, ...mockFollowers];
    final users = userIds.map((id) => allUsers.firstWhere(
      (user) => user.id == id,
      orElse: () => mockFollowers.first, // fallback
    )).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('$title (${users.length})'),
      ),
      body: SafeArea(
        child: users.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isFollowersPage ? Icons.people_outline : Icons.person_add_outlined,
                      size: 64,
                      color: theme.colorScheme.outline,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      isFollowersPage ? 'Henüz takipçi yok' : 'Kimse takip edilmiyor',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isFollowersPage 
                          ? 'İçerik paylaştıkça takipçiler artacak'
                          : 'İlginizi çeken içerik üreticilerini takip edin',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.outline,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.only(top: 8, bottom: 100), // Bottom padding for navigation bar
                itemCount: users.length,
                itemBuilder: (context, index) {
                  final user = users[index];
                  final isCurrentUserFollowing = currentUser != null 
                      ? followNotifier.isFollowing(currentUser.id, user.id)
                      : false;
                  
                  return _buildUserCard(
                    user, 
                    currentUser, 
                    followNotifier, 
                    isCurrentUserFollowing, 
                    theme, 
                    context,
                  );
                },
              ),
      ),
    );
  }

  Widget _buildUserCard(
    HeplinkUser user,
    HeplinkUser? currentUser,
    FollowNotifier followNotifier,
    bool isFollowing,
    ThemeData theme,
    BuildContext context,
  ) {
    final canFollow = currentUser?.canFollowCreators == true || 
                     currentUser?.userType.canSendNotifications == true; // Pro creators can follow
    
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primaryContainer,
          child: user.profileImageUrl != null
              ? ClipOval(child: Image.network(user.profileImageUrl!))
              : Text(
                  user.displayName.substring(0, 1).toUpperCase(),
                  style: TextStyle(
                    color: theme.colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
        title: Text(
          user.displayName,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              user.userType.displayName,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
            if (user.bio != null) ...[
              const SizedBox(height: 4),
              Text(
                user.bio!,
                style: theme.textTheme.bodySmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Stats
            if (user.canCreateLinks) ...[
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${user.followerCount}',
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Takipçi',
                    style: theme.textTheme.labelSmall,
                  ),
                ],
              ),
              const SizedBox(width: 16),
            ],
            
            // Follow/Unfollow button
            if (canFollow && currentUser != null && currentUser.id != user.id)
              FilledButton.tonal(
                onPressed: () {
                  if (isFollowing) {
                    followNotifier.unfollowUser(currentUser.id, user.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${user.displayName} takipten çıkarıldı')),
                    );
                  } else {
                    followNotifier.followUser(currentUser.id, user.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${user.displayName} takip edildi')),
                    );
                  }
                },
                style: FilledButton.styleFrom(
                  backgroundColor: isFollowing 
                      ? theme.colorScheme.errorContainer
                      : theme.colorScheme.primaryContainer,
                  foregroundColor: isFollowing 
                      ? theme.colorScheme.onErrorContainer
                      : theme.colorScheme.onPrimaryContainer,
                ),
                child: Text(isFollowing ? 'Takipten Çık' : 'Takip Et'),
              ),
          ],
        ),
        onTap: () {
          // Navigate to user profile if public
          if (user.isProfilePublic) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${user.displayName} profiline gidilecek')),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Bu profil herkese açık değil')),
            );
          }
        },
      ),
    );
  }
}