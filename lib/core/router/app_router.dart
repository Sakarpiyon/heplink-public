import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/data/mock_repository.dart';
import '../../shared/models/user_model.dart';

import '../../app/view/app_shell.dart';
import '../../features/creator/presentation/pages/creator_hub_page.dart';
import '../../features/creator/presentation/pages/creator_profile_page.dart';
import '../../features/home/presentation/pages/home_dashboard_page.dart';
import '../../features/menu/presentation/pages/about_page.dart';
import '../../features/menu/presentation/pages/announcements_page.dart';
import '../../features/menu/presentation/pages/contact_page.dart';
import '../../features/menu/presentation/pages/content_management_page.dart';
import '../../features/menu/presentation/pages/faq_page.dart';
import '../../features/menu/presentation/pages/kvkk_page.dart';
import '../../features/menu/presentation/pages/membership_page.dart';
import '../../features/menu/presentation/pages/notifications_page.dart';
import '../../features/menu/presentation/pages/settings_page.dart';
import '../../features/menu/presentation/pages/terms_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/shared/presentation/pages/history_placeholder_page.dart';

import '../../features/shared/presentation/pages/scan_placeholder_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/profile/presentation/pages/user_profile_page.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final _homeNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'home');
final _scanNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'scan');
final _historyNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'history');
final _creatorNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'creator');
final _profileNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'profile');

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/onboarding',
    routes: [
      GoRoute(
        path: '/',
        redirect: (context, state) => '/home',
      ),
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      // (creator profile and manage routes are handled inside the shell branch below)
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShell(shell: navigationShell),
        branches: [
          StatefulShellBranch(
            navigatorKey: _homeNavigatorKey,
            routes: [
              GoRoute(
                path: '/home',
                name: 'home',
                pageBuilder: (context, state) => const NoTransitionPage(child: HomeDashboardPage()),
              ),
                  // Creator profile route (render inside shell so AppShell and drawer remain active)
                  GoRoute(
                    path: '/creator/profile/:id',
                    name: 'creator-profile',
                    pageBuilder: (context, state) {
                      final id = state.pathParameters['id']!;
                      final name = state.extra as String? ?? 'Creator';
                      return NoTransitionPage(child: CreatorProfilePage(creatorId: id, creatorName: name));
                    },
                    redirect: (context, state) {
                      final container = ProviderScope.containerOf(context);
                      final repo = container.read(mockRepositoryProvider);
                      final id = state.pathParameters['id']!;
                      try {
                        final user = repo.getUserById(id);
                        if (user.role != UserRole.influencer) {
                          return '/';
                        }
                      } catch (e) {
                        return '/';
                      }
                      return null;
                    },
                  ),
                  GoRoute(
                    path: '/creator/manage',
                    name: 'content-management',
                    pageBuilder: (context, state) => const NoTransitionPage(child: ContentManagementPage()),
                  ),
              // Pages that should be shown inside the shell
              GoRoute(
                path: '/settings',
                name: 'settings',
                pageBuilder: (context, state) => const NoTransitionPage(child: SettingsPage()),
              ),
              GoRoute(
                path: '/notifications',
                name: 'notifications',
                pageBuilder: (context, state) => const NoTransitionPage(child: NotificationsPage()),
              ),
              GoRoute(
                path: '/announcements',
                name: 'announcements',
                pageBuilder: (context, state) => const NoTransitionPage(child: AnnouncementsPage()),
              ),
              GoRoute(
                path: '/membership',
                name: 'membership',
                pageBuilder: (context, state) => const NoTransitionPage(child: MembershipPage()),
              ),
              GoRoute(
                path: '/policies/kvkk',
                name: 'kvkk',
                pageBuilder: (context, state) => const NoTransitionPage(child: KvkkPage()),
              ),
              GoRoute(
                path: '/policies/terms',
                name: 'terms',
                pageBuilder: (context, state) => const NoTransitionPage(child: TermsPage()),
              ),
              GoRoute(
                path: '/support/faq',
                name: 'faq',
                pageBuilder: (context, state) => const NoTransitionPage(child: FaqPage()),
              ),
              GoRoute(
                path: '/support/contact',
                name: 'contact',
                pageBuilder: (context, state) => const NoTransitionPage(child: ContactPage()),
              ),
              GoRoute(
                path: '/about',
                name: 'about',
                pageBuilder: (context, state) => const NoTransitionPage(child: AboutPage()),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _scanNavigatorKey,
            routes: [
              GoRoute(
                path: '/scan',
                name: 'scan',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: ScanPlaceholderPage()),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _historyNavigatorKey,
            routes: [
              GoRoute(
                path: '/history',
                name: 'history',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: HistoryPlaceholderPage()),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _creatorNavigatorKey,
            routes: [
              GoRoute(
                path: '/creator',
                name: 'creator',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: CreatorHubPage()),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _profileNavigatorKey,
            routes: [
              GoRoute(
                path: '/profile',
                name: 'profile',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: UserProfilePage()),
              ),
            ],
          ),
        ],
      ),
    ],
    redirect: (context, state) {
      if (state.matchedLocation == '/onboarding' && state.extra == 'skip') {
        return '/home';
      }
      return null;
    },
  );
});
