import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/data_providers.dart';
import '../../../../core/providers/user_provider.dart';
import '../../../../shared/models/link_item.dart';
import '../../../../shared/models/link_model.dart' as lm;
import '../../../../l10n/app_localizations.dart';
// ...existing code...
import '../../../../shared/widgets/liquid_background.dart';
import '../../../../shared/widgets/link_card.dart';
import '../../../../shared/data/mock_repository.dart';
import '../widgets/link_form_dialog.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

class CreatorProfilePage extends ConsumerWidget {
  const CreatorProfilePage({super.key, required this.creatorId, required this.creatorName});

  final String creatorId;
  final String creatorName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
  final l10n = AppLocalizations.of(context)!;
  // session variable not needed here; use currentUserIdProvider to determine viewer id
  final links = ref.watch(creatorLinksProvider(creatorId));
    // creatorLinksProvider currently returns a list of LinkModel;
    // convert them to LinkItem instances which LinkCard expects.
  final linkItems = links.map((l) {
      final mappedType = () {
        switch (l.type) {
          case lm.LinkType.website:
            return LinkType.website;
          case lm.LinkType.product:
          case lm.LinkType.article:
            return LinkType.website;
          case lm.LinkType.appDownload:
            return LinkType.app;
          case lm.LinkType.social:
            return LinkType.social;
          case lm.LinkType.other:
            return LinkType.other;
        }
      }();

      final mappedStatus = () {
        switch (l.status) {
          case lm.LinkStatus.active:
            return LinkStatus.active;
          case lm.LinkStatus.passive:
            return LinkStatus.paused;
        }
      }();

      return LinkItem(
        id: l.id,
        title: l.title,
        url: l.url,
        type: mappedType,
        creatorName: creatorName,
        creatorId: l.userId,
        createdAt: l.createdAt,
        subtitle: l.description,
        clicks: l.totalClicks,
        status: mappedStatus,
      );
    }).toList();
  final followManager = ref.watch(followManagerProvider);
  final isFollowing = followManager.contains(creatorId);
  final viewerId = ref.watch(currentUserIdProvider);

  // Debug: log viewer/creator/follow state to diagnose disabled button
  // ignore: avoid_print
  print('[CreatorProfilePage] viewerId=$viewerId creatorId=$creatorId isFollowing=$isFollowing');

  // Show all active links when visiting creator profiles
  // Only filter out paused/inactive links
  final visibleLinkItems = linkItems.where((item) => item.status == LinkStatus.active).toList();

    // Build a Scaffold similar to AppPageScaffold so we can add floatingActionButton
    final viewer = ref.read(userProvider);
    final showFab = viewer.userId == creatorId && viewer.userType == UserType.creator;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(creatorName),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              context.go('/');
            }
          },
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          const LiquidBackground(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: ListView.separated(
                padding: const EdgeInsets.only(bottom: 100),
                itemCount: visibleLinkItems.length + 1,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  if (index == 0) {
                    final canFollow = viewerId != creatorId;
                    final canFollowCreator = true; // permission gating handled globally
                    // Debug: log computed flags
                    // ignore: avoid_print
                    print('[CreatorProfilePage] canFollow=$canFollow canFollowCreator=$canFollowCreator');

                    return _ProfileHeader(
                      name: creatorName,
                      creatorId: creatorId,
                      canFollow: canFollow,
                      isFollowing: isFollowing,
                      canFollowCreator: canFollowCreator,
                      l10n: l10n,
                    );
                  }
                  final item = visibleLinkItems[index - 1];
                  return LinkCard(item: item);
                },
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: showFab
          ? FloatingActionButton(
              onPressed: () async {
                final created = await showLinkFormDialog(context, ref, creatorId);
                if (created) {
                  // refresh provider to reflect new link
                      ref.invalidate(creatorLinksProvider(creatorId));
                }
              },
              child: const Icon(Icons.add),
            )
          : null,
    );
  }

  
}

class _ProfileHeader extends ConsumerWidget {
  const _ProfileHeader({
    required this.name,
    required this.creatorId,
    required this.canFollow,
    required this.canFollowCreator,
    required this.isFollowing,
    required this.l10n,
  });

  final String name;
  final String creatorId;
  final bool canFollow;
  final bool canFollowCreator;
  final bool isFollowing;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final repo = ref.read(mockRepositoryProvider);
    final user = repo.getUserById(creatorId);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 40,
          backgroundImage: user.profileImageUrl != null 
              ? NetworkImage(user.profileImageUrl!) 
              : null,
          child: user.profileImageUrl == null 
              ? Text(name.characters.first.toUpperCase(), style: theme.textTheme.headlineMedium)
              : null,
        ),
        const SizedBox(height: 16),
        Text(user.displayName, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
        if (user.username != user.displayName)
          Text('@${user.username}', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.7))),
        const SizedBox(height: 8),
        if (user.bio != null && user.bio!.isNotEmpty) ...[
          Text(user.bio!, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 12),
        ],
        // Social Links
        if (user.socialLinks.isNotEmpty) ...[
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: [
              for (final entry in user.socialLinks.entries)
                InkWell(
                  onTap: () async {
                    final url = entry.key == 'instagram' 
                        ? 'https://instagram.com/${entry.value.replaceAll('@', '')}'
                        : entry.key == 'tiktok'
                        ? 'https://tiktok.com/@${entry.value.replaceAll('@', '')}'
                        : entry.value;
                    final uri = Uri.tryParse(url);
                    if (uri != null) {
                      await launchUrl(uri, mode: LaunchMode.externalApplication);
                    }
                  },
                  child: Chip(
                    avatar: Icon(
                      entry.key == 'instagram' ? Icons.camera_alt : 
                      entry.key == 'tiktok' ? Icons.music_note :
                      Icons.link,
                      size: 16,
                    ),
                    label: Text(entry.value),
                    backgroundColor: theme.colorScheme.primaryContainer.withOpacity(0.3),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
        ],
        // Contact info (only show if available)
        if (user.email.isNotEmpty || user.phone != null) ...[
          Text('İletişim', style: theme.textTheme.labelLarge),
          const SizedBox(height: 4),
          if (user.email.isNotEmpty)
            Text(user.email, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.primary)),
          if (user.phone != null && user.phone!.isNotEmpty)
            Text(user.phone!, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.primary)),
          const SizedBox(height: 12),
        ],
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: (canFollow && canFollowCreator)
                    ? () {
                        // Toggle follow state and show message for the new state.
                        final newIsFollowing = !isFollowing;
                        ref.read(followManagerProvider.notifier).toggleFollow(creatorId);
                        final followText = newIsFollowing ? l10n.followCreatorSuccess(name) : l10n.followCreatorCta;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(followText)),
                        );
                      }
                    : null,
                icon: Icon(isFollowing ? Icons.check_circle : Icons.favorite_outline),
                label: Text(isFollowing ? l10n.followCreatorSuccess(name) : l10n.followCreatorCta),
              ),
            ),
            const SizedBox(width: 12),
            if (ref.read(userProvider).userId == creatorId && ref.read(userProvider).isCreatorPro)
              FilledButton.icon(
                onPressed: () => _openEditProfile(context, ref),
                icon: const Icon(Icons.edit),
                label: const Text('Edit'),
              ),
          ],
        ),
        if (!(canFollow && canFollowCreator))
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              l10n.membershipRequiresCreator,
              style: theme.textTheme.bodySmall,
            ),
          ),
      ],
    );
  }

  void _openEditProfile(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final repo = ref.read(mockRepositoryProvider);
    final user = repo.getUserById(creatorId);
    final instagramCtrl = TextEditingController(text: user.socialLinks['instagram'] ?? '');
    final twitterCtrl = TextEditingController(text: user.socialLinks['twitter'] ?? '');
    final tiktokCtrl = TextEditingController(text: user.socialLinks['tiktok'] ?? '');

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.membershipCreatorInfo),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: instagramCtrl, decoration: const InputDecoration(labelText: 'Instagram')),
            const SizedBox(height: 8),
            TextField(controller: twitterCtrl, decoration: const InputDecoration(labelText: 'Twitter')),
            const SizedBox(height: 8),
            TextField(controller: tiktokCtrl, decoration: const InputDecoration(labelText: 'TikTok')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              final map = <String, String>{};
              if (instagramCtrl.text.isNotEmpty) map['instagram'] = instagramCtrl.text;
              if (twitterCtrl.text.isNotEmpty) map['twitter'] = twitterCtrl.text;
              if (tiktokCtrl.text.isNotEmpty) map['tiktok'] = tiktokCtrl.text;
              repo.updateUserSocialLinks(creatorId, map);
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(const SnackBar(content: Text('Profile saved')));
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
