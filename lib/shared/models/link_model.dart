import 'package:equatable/equatable.dart';

enum LinkType { website, product, article, appDownload, social, other }

enum LinkStatus { active, passive }

class LinkModel extends Equatable {
  const LinkModel({
    required this.id,
    required this.userId,
    required this.url,
    required this.title,
    required this.type,
    required this.createdAt,
    this.linkGroupId,
    this.description,
    this.status = LinkStatus.active,
    this.totalClicks = 0,
  });

  final String id;
  final String userId;
  final String? linkGroupId;
  final String url;
  final String title;
  final String? description;
  final LinkType type;
  final LinkStatus status;
  final DateTime createdAt;
  final int totalClicks;

  bool get isActive => status == LinkStatus.active;

  @override
  List<Object?> get props => [
        id,
        userId,
        linkGroupId,
        url,
        title,
        description,
        type,
        status,
        createdAt,
        totalClicks,
      ];
}

class LinkGroupModel extends Equatable {
  const LinkGroupModel({
    required this.id,
    required this.userId,
    required this.title,
    this.description,
    this.logoUrl,
    this.displayOrder = 0,
  });

  final String id;
  final String userId;
  final String title;
  final String? description;
  final String? logoUrl;
  final int displayOrder;

  @override
  List<Object?> get props => [id, userId, title, description, logoUrl, displayOrder];
}
