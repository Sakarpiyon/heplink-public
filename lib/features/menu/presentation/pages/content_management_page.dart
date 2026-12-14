import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/user_provider.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/app_page_scaffold.dart';
import '../../../../shared/widgets/glass_container.dart';

class ContentManagementPage extends ConsumerWidget {
  const ContentManagementPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final user = ref.watch(userProvider);

    return AppPageScaffold(
      title: l10n.drawerContentManager,
      builder: (context) {
        if (!user.canAccessCreatorMenus) {
          return GlassContainer(
            padding: const EdgeInsets.all(24),
            child: Text(
              l10n.membershipLockedMessage,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GlassContainer(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.drawerContentManager,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.membershipCreatorInfo,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            GlassContainer(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  ListTile(
                    leading: Icon(Icons.link_outlined),
                    title: Text('Link ekle / düzenle'),
                    subtitle: Text(
                      'Sürükle-bırak ile sıralama ve koleksiyon yönetimi',
                    ),
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.analytics_outlined),
                    title: Text('Analitik panosu'),
                    subtitle: Text('Tıklama, kaynak ve ülke bazlı raporlar'),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
