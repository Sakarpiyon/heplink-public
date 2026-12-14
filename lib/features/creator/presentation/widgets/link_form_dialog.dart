import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/data/mock_repository.dart';
import '../../../../shared/models/link_model.dart';
import '../../../../l10n/app_localizations.dart';

/// Shows a dialog that creates a new [LinkModel] for [creatorId].
/// Returns true if a link was successfully created.
Future<bool> showLinkFormDialog(BuildContext context, WidgetRef ref, String creatorId) async {
  final l10n = AppLocalizations.of(context)!;
  final titleCtrl = TextEditingController();
  final urlCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  var type = LinkType.website;
  String? groupId;

  final repo = ref.read(mockRepositoryProvider);
  final groups = repo.linkGroups.where((g) => g.userId == creatorId).toList();

  final result = await showDialog<bool>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text(l10n.membershipCreatorInfo),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: titleCtrl, decoration: InputDecoration(labelText: 'Title')),
              const SizedBox(height: 8),
              TextField(controller: urlCtrl, decoration: InputDecoration(labelText: 'URL')),
              const SizedBox(height: 8),
              DropdownButtonFormField<LinkType>(
                value: type,
                onChanged: (v) => type = v ?? LinkType.website,
                items: LinkType.values
                    .map((t) => DropdownMenuItem(value: t, child: Text(t.toString().split('.').last)))
                    .toList(),
                decoration: InputDecoration(labelText: 'Type'),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String?>(
                value: groupId,
                onChanged: (v) => groupId = v,
                decoration: InputDecoration(labelText: 'Group'),
                items: [
                  const DropdownMenuItem(value: null, child: Text('None')),
                  for (final g in groups) DropdownMenuItem(value: g.id, child: Text(g.title)),
                ],
              ),
              const SizedBox(height: 8),
              TextField(controller: descCtrl, decoration: InputDecoration(labelText: 'Description'), maxLines: 3),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              final title = titleCtrl.text.trim();
              final url = urlCtrl.text.trim();
              if (title.isEmpty || url.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Title and URL are required')));
                return;
              }
              try {
                repo.createLink(
                  userId: creatorId,
                  linkGroupId: groupId,
                  url: url,
                  title: title,
                  description: descCtrl.text.isEmpty ? null : descCtrl.text,
                  type: type,
                );
                Navigator.of(context).pop(true);
              } catch (e) {
                Navigator.of(context).pop(false);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
              }
            },
            child: const Text('Save'),
          ),
        ],
      );
    },
  );

  return result == true;
}
