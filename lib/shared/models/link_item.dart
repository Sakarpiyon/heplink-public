enum LinkType { website, social, app, other }

enum LinkStatus { active, paused }

class LinkItem {
  const LinkItem({
    required this.id,
    required this.title,
    required this.url,
    required this.type,
    required this.creatorName,
    required this.creatorId,
    required this.createdAt,
    this.subtitle,
    this.clicks = 0,
    this.status = LinkStatus.active,
  });

  final String id;
  final String title;
  final String url;
  final LinkType type;
  final String creatorName;
  final String creatorId;
  final DateTime createdAt;
  final String? subtitle;
  final int clicks;
  final LinkStatus status;
}
