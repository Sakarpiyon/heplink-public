import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/app_settings_provider.dart';
import '../../../../core/providers/global_user_provider.dart';

import '../../../../l10n/app_localizations.dart';

import '../../../../shared/data/mock_links.dart';
import '../../../../shared/widgets/glass_container.dart';
import '../../../../shared/widgets/link_card.dart';
import '../../../../shared/widgets/liquid_background.dart';
import '../../../../shared/widgets/user_type_card.dart';

class HomeDashboardPage extends ConsumerWidget {
  const HomeDashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final settingsNotifier = ref.read(appSettingsProvider.notifier);
    final currentUser = ref.watch(globalCurrentUserProvider);


    final userTypeLabel = currentUser?.userType.displayName ?? 'Misafir';
    final subscriptionLabel = currentUser?.packageName ?? 'Paket Yok';

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(l10n.shellHome),
        actions: [
          IconButton(
            tooltip: l10n.actionLanguage,
            onPressed: settingsNotifier.cycleLocale,
            icon: const Icon(Icons.translate_rounded),
          ),
          IconButton(
            tooltip: l10n.actionTheme,
            onPressed: settingsNotifier.toggleThemeMode,
            icon: const Icon(Icons.brightness_medium_rounded),
          ),
          IconButton(
            tooltip: 'Kullanıcı Değiştir',
            onPressed: () => _showUserSwitcher(context, ref),
            icon: const Icon(Icons.switch_account),
          ),

        ],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          const LiquidBackground(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GlassContainer(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.appTagline,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '$userTypeLabel • $subscriptionLabel',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  for (final link in mockFeedLinks) ...[
                    LinkCard(
                      item: link, 
                      currentUser: currentUser,
                    ),
                    const SizedBox(height: 16),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showUserSwitcher(BuildContext context, WidgetRef ref) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const UserSwitcher(),
      ),
    );
  }
}
