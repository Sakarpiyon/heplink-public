import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/data/mock_repository.dart';
import '../../../../shared/models/user_model.dart';
import '../../../creator/presentation/pages/creator_profile_page.dart';

class AllProfilesPage extends ConsumerWidget {
  const AllProfilesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    final users = repo.users;

    return Scaffold(
      appBar: AppBar(title: const Text('Tüm Profiller')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: users.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final u = users[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: u.profileImageUrl != null ? NetworkImage(u.profileImageUrl!) : null,
              child: u.profileImageUrl == null ? Text(u.displayName.characters.first.toUpperCase()) : null,
            ),
            title: Text(u.displayName),
            subtitle: Text(u.role == UserRole.influencer ? 'İçerik Üretici' : 'Kullanıcı'),
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => CreatorProfilePage(creatorId: u.id, creatorName: u.displayName),
              ));
            },
          );
        },
      ),
    );
  }
}
