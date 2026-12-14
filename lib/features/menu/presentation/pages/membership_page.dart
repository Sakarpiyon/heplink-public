import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/user_provider.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/app_page_scaffold.dart';
import '../../../../shared/widgets/glass_container.dart';

class MembershipPage extends ConsumerWidget {
  const MembershipPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final user = ref.watch(userProvider);

    return AppPageScaffold(
      title: l10n.drawerMembership,
      builder: (context) {
        return ListView(
          children: [
            GlassContainer(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.drawerMembership,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    user.isCreator
                        ? l10n.membershipCreatorInfo
                        : l10n.membershipFollowerInfo,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            if (!user.isCreator)
              _FollowerPackages(l10n: l10n)
            else
              _CreatorPackages(l10n: l10n),
            if (!user.canAccessCreatorMenus)
              Padding(
                padding: const EdgeInsets.only(top: 24),
                child: GlassContainer(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.membershipRequiresCreator,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.workspace_premium_outlined),
                        label: Text(l10n.membershipUpgradePrompt),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _FollowerPackages extends StatelessWidget {
  const _FollowerPackages({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.membershipFollowerPackagesTitle,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          ListTile(
            leading: const Icon(Icons.play_circle_outline),
            title: const Text('Freemium'),
            subtitle: const Text('Ad-supported single link access'),
            trailing: const Text('₺0'),
          ),
          ListTile(
            leading: const Icon(Icons.auto_graph),
            title: const Text('Premium'),
            subtitle: const Text('Ad-free, history & instant link opening'),
            trailing: const Text('₺59 / ay'),
          ),
        ],
      ),
    );
  }
}

class _CreatorPackages extends StatelessWidget {
  const _CreatorPackages({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.membershipCreatorPackagesTitle,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          ListTile(
            leading: const Icon(Icons.analytics_outlined),
            title: const Text('Creator Standard'),
            subtitle: const Text('5 koleksiyon, temel analitik'),
            trailing: const Text('₺129 / ay'),
          ),
          ListTile(
            leading: const Icon(Icons.workspace_premium),
            title: const Text('Creator Pro'),
            subtitle: const Text(
              'Sınırsız link, gelişmiş raporlar, ekip yetkilendirme',
            ),
            trailing: const Text('₺219 / ay'),
          ),
        ],
      ),
    );
  }
}
