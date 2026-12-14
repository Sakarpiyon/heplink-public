import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/models/user_link.dart';
import '../../../../shared/models/heplink_user.dart';
import '../../../../core/providers/link_provider.dart';
import '../../../../core/providers/global_user_provider.dart';

class LinkManagementPage extends ConsumerStatefulWidget {
  const LinkManagementPage({super.key});

  @override
  ConsumerState<LinkManagementPage> createState() => _LinkManagementPageState();
}

class _LinkManagementPageState extends ConsumerState<LinkManagementPage> with TickerProviderStateMixin {
  late TabController _tabController;
  bool _showDeleted = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = ref.watch(globalCurrentUserProvider);
    final theme = Theme.of(context);

    if (currentUser == null || !currentUser.canCreateLinks) {
      return Scaffold(
        appBar: AppBar(title: const Text('Link Yönetimi')),
        body: const Center(
          child: Text('Bu özellik için yetkiniz bulunmuyor.'),
        ),
      );
    }

    final linksNotifier = ref.read(userLinksProvider(currentUser.id).notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Link Yönetimi'),
        actions: [
          if (currentUser.canRecoverDeletedLinks)
            IconButton(
              icon: Icon(_showDeleted ? Icons.visibility_off : Icons.delete_outline),
              onPressed: () => setState(() => _showDeleted = !_showDeleted),
              tooltip: _showDeleted ? 'Silinenleri Gizle' : 'Silinenleri Göster',
            ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(
              text: 'Aktif Links',
              icon: Badge(
                label: Text('${linksNotifier.activeLinks.length}'),
                child: const Icon(Icons.link),
              ),
            ),
            Tab(
              text: 'Pasif Links',
              icon: Badge(
                label: Text('${linksNotifier.inactiveLinks.length}'),
                child: const Icon(Icons.link_off),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Link limit info
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: theme.colorScheme.surfaceContainer,
            child: Row(
              children: [
                Icon(Icons.info_outline, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  linksNotifier.getActiveLinkLimitInfo(currentUser.userType),
                  style: theme.textTheme.bodyMedium,
                ),
                const Spacer(),
                if (linksNotifier.canAddMoreLinks(currentUser.userType))
                  FilledButton.icon(
                    onPressed: () => _showAddLinkDialog(context, currentUser, linksNotifier),
                    icon: const Icon(Icons.add),
                    label: const Text('Yeni Link'),
                  ),
              ],
            ),
          ),
          
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Active Links
                _buildLinkList(linksNotifier.activeLinks, currentUser, linksNotifier, theme, context),
                // Inactive Links
                _buildLinkList(linksNotifier.inactiveLinks, currentUser, linksNotifier, theme, context),
              ],
            ),
          ),
          
          // Deleted links section (if enabled for pro users)
          if (_showDeleted && currentUser.canRecoverDeletedLinks && linksNotifier.deletedLinks.isNotEmpty) ...[
            const Divider(),
            Container(
              color: theme.colorScheme.errorContainer.withOpacity(0.3),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Icon(Icons.delete, color: theme.colorScheme.error),
                        const SizedBox(width: 8),
                        Text(
                          'Silinmiş Linkler (${linksNotifier.deletedLinks.length})',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: theme.colorScheme.error,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 200,
                    child: _buildDeletedLinkList(linksNotifier.deletedLinks, currentUser, linksNotifier, theme, context),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildLinkList(List<UserLink> links, HeplinkUser user, UserLinksNotifier notifier, ThemeData theme, BuildContext context) {
    if (links.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.link_off, size: 64, color: theme.colorScheme.outline),
            const SizedBox(height: 16),
            Text(
              'Henüz link eklenmemiş',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Yeni link eklemek için + butonunu kullanın',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 88),
      child: ReorderableListView.builder(
        itemCount: links.length,
        onReorder: (oldIndex, newIndex) {
          // Only allow reordering for pro users
          if (user.userType.canViewAllLinkStats) {
            notifier.reorderLinks(oldIndex, newIndex);
          }
        },
        itemBuilder: (context, index) {
          final link = links[index];
          return _buildLinkCard(link, user, notifier, theme, context);
        },
      ),
    );
  }

  Widget _buildDeletedLinkList(List<UserLink> links, HeplinkUser user, UserLinksNotifier notifier, ThemeData theme, BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 88),
      itemCount: links.length,
      itemBuilder: (context, index) {
        final link = links[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: ListTile(
            leading: const Icon(Icons.delete, color: Colors.red),
            title: Text(
              link.title,
              style: TextStyle(
                decoration: TextDecoration.lineThrough,
                color: theme.colorScheme.outline,
              ),
            ),
            subtitle: Text(
              'Silinme: ${_formatDate(link.createdAt)} • ${link.clickCount} tık',
              style: theme.textTheme.bodySmall,
            ),
            trailing: FilledButton.tonal(
              onPressed: () {
                notifier.recoverDeletedLink(link.id);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Link geri alındı ve pasif duruma getirildi')),
                );
              },
              child: const Text('Geri Al'),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLinkCard(UserLink link, HeplinkUser user, UserLinksNotifier notifier, ThemeData theme, BuildContext context) {
    final isActive = link.isActive;
    
    return Card(
      key: ValueKey(link.id),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: isActive ? theme.colorScheme.primaryContainer : theme.colorScheme.surfaceContainer,
              child: Icon(
                isActive ? Icons.link : Icons.link_off,
                color: isActive ? theme.colorScheme.primary : theme.colorScheme.outline,
              ),
            ),
            title: Text(
              link.title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (link.description != null) ...[
                  Text(
                    link.description!,
                    style: theme.textTheme.bodySmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                ],
                Text(
                  link.url,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
            trailing: PopupMenuButton<String>(
              onSelected: (value) => _handleLinkAction(value, link, user, notifier, context),
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'toggle',
                  child: Row(
                    children: [
                      Icon(isActive ? Icons.pause : Icons.play_arrow),
                      const SizedBox(width: 8),
                      Text(isActive ? 'Pasife Al' : 'Aktif Et'),
                    ],
                  ),
                ),
                if (user.canViewLinkStats)
                  const PopupMenuItem(
                    value: 'stats',
                    child: Row(
                      children: [
                        Icon(Icons.analytics),
                        SizedBox(width: 8),
                        Text('İstatistikler'),
                      ],
                    ),
                  ),
                if (isActive && user.canSendNotifications && link.canSendNotification)
                  const PopupMenuItem(
                    value: 'notify',
                    child: Row(
                      children: [
                        Icon(Icons.notifications),
                        SizedBox(width: 8),
                        Text('Bildirim Gönder'),
                      ],
                    ),
                  ),
                const PopupMenuItem(
                  value: 'edit',
                  child: Row(
                    children: [
                      Icon(Icons.edit),
                      SizedBox(width: 8),
                      Text('Düzenle'),
                    ],
                  ),
                ),
                const PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete, color: Colors.red),
                      SizedBox(width: 8),
                      Text('Sil', style: TextStyle(color: Colors.red)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Stats row
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _buildStatChip(Icons.mouse, '${link.clickCount} Tık', theme),
                const SizedBox(width: 8),
                _buildStatChip(Icons.calendar_today, _formatDate(link.createdAt), theme),
                if (link.lastClickedAt != null) ...[
                  const SizedBox(width: 8),
                  _buildStatChip(Icons.schedule, 'Son: ${_formatDate(link.lastClickedAt!)}', theme),
                ],
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: isActive ? Colors.green.withOpacity(0.2) : Colors.orange.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    link.displayStatus,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: isActive ? Colors.green : Colors.orange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatChip(IconData icon, String label, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: theme.colorScheme.outline),
          const SizedBox(width: 4),
          Text(
            label,
            style: theme.textTheme.labelSmall,
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    
    if (diff.inDays > 0) return '${diff.inDays}g önce';
    if (diff.inHours > 0) return '${diff.inHours}s önce';
    if (diff.inMinutes > 0) return '${diff.inMinutes}dk önce';
    return 'Şimdi';
  }

  void _handleLinkAction(String action, UserLink link, HeplinkUser user, UserLinksNotifier notifier, BuildContext context) {
    switch (action) {
      case 'toggle':
        notifier.toggleLinkStatus(link.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Link ${link.isActive ? "pasife alındı" : "aktif edildi"}')),
        );
        break;
      case 'stats':
        _showLinkStats(context, link, user);
        break;
      case 'notify':
        _sendNotification(context, link, notifier);
        break;
      case 'edit':
        _showEditLinkDialog(context, link, user, notifier);
        break;
      case 'delete':
        _showDeleteConfirmation(context, link, notifier);
        break;
    }
  }

  void _showAddLinkDialog(BuildContext context, HeplinkUser user, UserLinksNotifier notifier) {
    final titleController = TextEditingController();
    final urlController = TextEditingController();
    final descController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Yeni Link Ekle'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Başlık',
                hintText: 'Link başlığını girin',
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: urlController,
              decoration: const InputDecoration(
                labelText: 'URL',
                hintText: 'https://example.com',
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descController,
              decoration: const InputDecoration(
                labelText: 'Açıklama (Opsiyonel)',
                hintText: 'Link hakkında kısa bilgi',
              ),
              maxLines: 2,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('İptal'),
          ),
          FilledButton(
            onPressed: () {
              if (titleController.text.isNotEmpty && urlController.text.isNotEmpty) {
                final newLink = UserLink(
                  id: 'link_${DateTime.now().millisecondsSinceEpoch}',
                  title: titleController.text,
                  url: urlController.text,
                  creatorId: user.id,
                  status: LinkStatus.active,
                  description: descController.text.isNotEmpty ? descController.text : null,
                  createdAt: DateTime.now(),
                  order: notifier.activeLinks.length + 1,
                );
                notifier.addLink(newLink);
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Link başarıyla eklendi!')),
                );
              }
            },
            child: const Text('Ekle'),
          ),
        ],
      ),
    );
  }

  void _showEditLinkDialog(BuildContext context, UserLink link, HeplinkUser user, UserLinksNotifier notifier) {
    final titleController = TextEditingController(text: link.title);
    final urlController = TextEditingController(text: link.url);
    final descController = TextEditingController(text: link.description ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Link Düzenle'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Başlık'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: urlController,
              decoration: const InputDecoration(labelText: 'URL'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: 'Açıklama'),
              maxLines: 2,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('İptal'),
          ),
          FilledButton(
            onPressed: () {
              final updatedLink = link.copyWith(
                title: titleController.text,
                url: urlController.text,
                description: descController.text.isNotEmpty ? descController.text : null,
              );
              notifier.updateLink(updatedLink);
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Link güncellendi!')),
              );
            },
            child: const Text('Güncelle'),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, UserLink link, UserLinksNotifier notifier) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Link Sil'),
        content: Text('${link.title} linkini silmek istediğinizden emin misiniz? Bu işlem geri alınamaz.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('İptal'),
          ),
          FilledButton(
            onPressed: () {
              notifier.deleteLink(link.id);
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Link silindi')),
              );
            },
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Sil'),
          ),
        ],
      ),
    );
  }

  void _showLinkStats(BuildContext context, UserLink link, HeplinkUser user) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('${link.title} İstatistikleri'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Toplam Tık: ${link.clickCount}'),
            Text('Oluşturulma: ${link.createdAt.toString().split('.')[0]}'),
            if (link.lastClickedAt != null)
              Text('Son Tık: ${link.lastClickedAt.toString().split('.')[0]}'),
            Text('Durum: ${link.displayStatus}'),
            if (user.canViewAllLinkStats) ...[
              const SizedBox(height: 16),
              const Text('Bu hafta: 23 tık'),
              const Text('Bu ay: 89 tık'),
              const Text('Ortalama günlük: 3.2 tık'),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Kapat'),
          ),
        ],
      ),
    );
  }

  void _sendNotification(BuildContext context, UserLink link, UserLinksNotifier notifier) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Bildirim Gönder'),
        content: Text('${link.title} linki için takipçilerinize bildirim gönderilsin mi?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('İptal'),
          ),
          FilledButton(
            onPressed: () {
              final updatedLink = link.copyWith(
                notificationSentAt: DateTime.now(),
                canSendNotification: false,
              );
              notifier.updateLink(updatedLink);
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Bildirim gönderildi!')),
              );
            },
            child: const Text('Gönder'),
          ),
        ],
      ),
    );
  }
}