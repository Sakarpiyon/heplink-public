import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers/user_provider.dart';
import '../../core/providers/mock_auth_provider.dart';
import '../../l10n/app_localizations.dart';

class AppSideDrawer extends ConsumerWidget {
  const AppSideDrawer({super.key, this.onNavigate});

  final VoidCallback? onNavigate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final routerState = GoRouterState.of(context);
    final location = routerState.matchedLocation;
    final router = GoRouter.of(context);
    final user = ref.watch(userProvider);

    final sections = _buildSections(l10n, user);

    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              margin: EdgeInsets.zero,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primary.withValues(alpha: 0.08),
                    Theme.of(context).colorScheme.secondary.withValues(alpha: 0.06),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    child: const Icon(Icons.blur_on, color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.appTitle,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    l10n.appTagline,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            for (final section in sections) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  section.header,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.8),
                  ),
                ),
              ),
              for (final item in section.items)
                ListTile(
                  leading: Icon(item.icon),
                  title: Text(item.label),
                  selected: location.startsWith(item.route),
                  onTap: () {
                    if (!_canAccess(item.route, user)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.membershipRequiresCreator)),
                      );
                      return;
                    }

                    // Routes that belong to main shell branches (home/scan/history/creator/profile)
                    const shellRoutes = {'/home', '/scan', '/history', '/creator', '/profile'};

                    if (shellRoutes.contains(item.route)) {
                      if (location != item.route) router.go(item.route);
                    } else {
                      // For other pages (settings, notifications, support, policies), push so shell remains visible
                      if (location != item.route) router.push(item.route);
                    }

                    onNavigate?.call();
                  },
                ),
              const Divider(height: 0),
            ],
            ListTile(
              leading: const Icon(Icons.logout_rounded),
              title: const Text('Çıkış'),
              onTap: () async {
                final mockAuth = ref.read(mockAuthStateProvider.notifier);
                await mockAuth.signOut();
                if (context.mounted) context.go('/login');
                onNavigate?.call();
              },
            ),
            const SizedBox(height: 12),
            // Theme and Language controls intentionally moved to SettingsPage
          ],
        ),
      ),
    );
  }

  List<_DrawerSection> _buildSections(AppLocalizations l10n, UserState user) {
    final accountItems = <_DrawerItem>[
      _DrawerItem(icon: Icons.person_outline, label: l10n.drawerProfile, route: '/profile'),
      if (user.canAccessCreatorMenus) _DrawerItem(icon: Icons.workspace_premium_outlined, label: l10n.drawerCreatorHub, route: '/creator'),
      if (user.canAccessCreatorMenus) _DrawerItem(icon: Icons.view_kanban_outlined, label: l10n.drawerContentManager, route: '/creator/manage'),
    ];

    final appItems = <_DrawerItem>[
      _DrawerItem(icon: Icons.tune, label: l10n.drawerSettings, route: '/settings'),
      _DrawerItem(icon: Icons.notifications_outlined, label: l10n.drawerNotifications, route: '/notifications'),
      _DrawerItem(icon: Icons.campaign_outlined, label: l10n.drawerAnnouncements, route: '/announcements'),
      _DrawerItem(icon: Icons.card_membership_outlined, label: l10n.drawerMembership, route: '/membership'),
    ];

    final legalItems = <_DrawerItem>[
      _DrawerItem(icon: Icons.shield_outlined, label: l10n.drawerKvkk, route: '/policies/kvkk'),
      _DrawerItem(icon: Icons.description_outlined, label: l10n.drawerTerms, route: '/policies/terms'),
    ];

    final supportItems = <_DrawerItem>[
      _DrawerItem(icon: Icons.question_mark_outlined, label: l10n.drawerFaq, route: '/support/faq'),
      _DrawerItem(icon: Icons.mail_outline, label: l10n.drawerContact, route: '/support/contact'),
      _DrawerItem(icon: Icons.info_outline, label: l10n.drawerAbout, route: '/about'),
    ];

    return [
      if (accountItems.isNotEmpty) _DrawerSection(header: l10n.drawerSectionAccount, items: accountItems),
      _DrawerSection(header: l10n.drawerSectionApp, items: appItems),
      _DrawerSection(header: l10n.drawerSectionLegal, items: legalItems),
      _DrawerSection(header: l10n.drawerSectionSupport, items: supportItems),
    ];
  }

  bool _canAccess(String route, UserState user) {
    const creatorRoutes = {'/creator', '/creator/manage'};
    if (creatorRoutes.contains(route) && !user.canAccessCreatorMenus) return false;
    return true;
  }
}

class _DrawerSection {
  const _DrawerSection({required this.header, required this.items});

  final String header;
  final List<_DrawerItem> items;
}

class _DrawerItem {
  const _DrawerItem({required this.icon, required this.label, required this.route});

  final IconData icon;
  final String label;
  final String route;
}
