import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';


import '../../l10n/app_localizations.dart';
import '../models/link_item.dart';
import '../models/heplink_user.dart';
import 'glass_container.dart';

class LinkCard extends ConsumerWidget {
  const LinkCard({super.key, required this.item, this.currentUser});

  final LinkItem item;
  final HeplinkUser? currentUser;

  IconData get _icon {
    switch (item.type) {
      case LinkType.website:
        return Icons.public;
      case LinkType.social:
        return Icons.alternate_email;
      case LinkType.app:
        return Icons.open_in_new;
      case LinkType.other:
        return Icons.link;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return GlassContainer(
      padding: const EdgeInsets.all(20),
      child: InkWell(
        onTap: () => _handleTap(context, ref),
        borderRadius: BorderRadius.circular(24),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.1),
              child: Icon(_icon, color: theme.colorScheme.primary),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      if (item.status == LinkStatus.paused)
                        Chip(
                          label: Text(
                            l10n.linkStatusPaused,
                            style: theme.textTheme.labelSmall,
                          ),
                          backgroundColor: theme.colorScheme.errorContainer
                              .withValues(alpha: 0.6),
                          side: BorderSide.none,
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.subtitle ?? item.url,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      // stronger contrast in dark mode
                      color: theme.brightness == Brightness.dark
                          ? theme.colorScheme.onSurface.withOpacity(0.95)
                          : theme.colorScheme.onSurface.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: () {
                      context.push(
                        '/creator/profile/${item.creatorId}',
                        extra: item.creatorName,
                      );
                    },
                    child: Text(
                      item.creatorName,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.primary,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleTap(BuildContext context, WidgetRef ref) {
    // Eğer kullanıcı ücretli üye ise direkt bağlantıyı aç
    if (currentUser?.userType.requiresAdWait == false) {
      _launchUrl();
    } else {
      // Ücretsiz kullanıcılar için reklam göster
      _showAdModal(context);
    }
  }

  void _launchUrl() async {
    final url = Uri.parse(item.url);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  void _showAdModal(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final parentContext = context;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: DraggableScrollableSheet(
            initialChildSize: 0.55,
            minChildSize: 0.25,
            maxChildSize: 0.95,
            expand: false,
            builder: (sheetInnerContext, controller) {
              return _AdModalContent(
                item: item,
                theme: theme,
                l10n: l10n,
                controller: controller,
                parentContext: parentContext,
                sheetContext: sheetContext,
              );
            },
          ),
        );
      },
    );
  }

  
}

class _AdModalContent extends StatefulWidget {
  const _AdModalContent({
    required this.item,
    required this.theme,
    required this.l10n,
    required this.controller,
    required this.parentContext,
    required this.sheetContext,
  });

  final LinkItem item;
  final ThemeData theme;
  final AppLocalizations l10n;
  final ScrollController controller;
  final BuildContext parentContext;
  final BuildContext sheetContext;

  @override
  State<_AdModalContent> createState() => _AdModalContentState();
}

class _AdModalContentState extends State<_AdModalContent> {
  int remainingSeconds = 20;
  bool canOpenLink = false;

  @override
  void initState() {
    super.initState();
    _startAdTimer();
  }

  void _startAdTimer() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) {
        setState(() {
          remainingSeconds--;
          if (remainingSeconds <= 0) {
            canOpenLink = true;
          }
        });
        return remainingSeconds > 0;
      }
      return false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: widget.controller,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.item.title, 
              style: widget.theme.textTheme.titleMedium?.copyWith(
                color: widget.theme.brightness == Brightness.dark
                    ? Colors.grey[300]
                    : widget.theme.textTheme.titleMedium?.color,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.item.url, 
              style: widget.theme.textTheme.bodyMedium?.copyWith(
                color: widget.theme.brightness == Brightness.dark
                    ? Colors.grey[400]
                    : widget.theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 12),
            // Creator name - clickable
            GestureDetector(
              onTap: () {
                Navigator.of(widget.sheetContext).pop();
                GoRouter.of(widget.parentContext).push(
                  '/creator/profile/${widget.item.creatorId}',
                  extra: widget.item.creatorName,
                );
              },
              child: Text(
                widget.item.creatorName,
                style: widget.theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: widget.theme.colorScheme.primary,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Container(
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(
                color: widget.theme.colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.l10n.linkAdPlaceholder,
                      style: widget.theme.textTheme.bodyLarge?.copyWith(
                        color: widget.theme.brightness == Brightness.dark
                            ? Colors.grey[300]
                            : widget.theme.colorScheme.onSecondaryContainer,
                      ),
                    ),
                    if (!canOpenLink) ...[
                      const SizedBox(height: 16),
                      CircularProgressIndicator(
                        value: (20 - remainingSeconds) / 20,
                        backgroundColor: widget.theme.colorScheme.outline.withOpacity(0.3),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$remainingSeconds saniye',
                        style: widget.theme.textTheme.bodyMedium?.copyWith(
                          color: widget.theme.brightness == Brightness.dark
                              ? Colors.grey[400]
                              : widget.theme.colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: canOpenLink ? () async {
                Navigator.of(widget.sheetContext).pop();
                final uri = Uri.tryParse(widget.item.url);
                if (uri != null) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                }
                ScaffoldMessenger.of(widget.parentContext).showSnackBar(
                  SnackBar(content: Text(widget.l10n.linkOpeningAfterAd(widget.item.url))),
                );
              } : null,
              child: Text(
                canOpenLink ? 'Bağlantıyı Aç' : 'Reklam İzleniyor... ($remainingSeconds)',
                style: TextStyle(
                  color: canOpenLink 
                      ? null 
                      : (widget.theme.brightness == Brightness.dark ? Colors.grey[500] : null),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
