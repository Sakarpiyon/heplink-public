import 'package:equatable/equatable.dart';

enum LinkStatus {
  active('Aktif'),
  inactive('Pasif'),
  deleted('Silinmiş');

  const LinkStatus(this.displayName);
  final String displayName;
}

class UserLink extends Equatable {
  const UserLink({
    required this.id,
    required this.title,
    required this.url,
    required this.creatorId,
    required this.status,
    required this.createdAt,
    this.description,
    this.thumbnailUrl,
    this.clickCount = 0,
    this.lastClickedAt,
    this.order = 0,
    this.canSendNotification = true,
    this.notificationSentAt,
  });

  final String id;
  final String title;
  final String url;
  final String creatorId;
  final LinkStatus status;
  final String? description;
  final String? thumbnailUrl;
  final int clickCount;
  final DateTime createdAt;
  final DateTime? lastClickedAt;
  final int order;
  final bool canSendNotification;
  final DateTime? notificationSentAt;

  bool get isActive => status == LinkStatus.active;
  bool get isDeleted => status == LinkStatus.deleted;
  
  String get displayStatus => status.displayName;

  UserLink copyWith({
    String? id,
    String? title,
    String? url,
    String? creatorId,
    LinkStatus? status,
    String? description,
    String? thumbnailUrl,
    int? clickCount,
    DateTime? createdAt,
    DateTime? lastClickedAt,
    int? order,
    bool? canSendNotification,
    DateTime? notificationSentAt,
  }) {
    return UserLink(
      id: id ?? this.id,
      title: title ?? this.title,
      url: url ?? this.url,
      creatorId: creatorId ?? this.creatorId,
      status: status ?? this.status,
      description: description ?? this.description,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      clickCount: clickCount ?? this.clickCount,
      createdAt: createdAt ?? this.createdAt,
      lastClickedAt: lastClickedAt ?? this.lastClickedAt,
      order: order ?? this.order,
      canSendNotification: canSendNotification ?? this.canSendNotification,
      notificationSentAt: notificationSentAt ?? this.notificationSentAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        url,
        creatorId,
        status,
        description,
        thumbnailUrl,
        clickCount,
        createdAt,
        lastClickedAt,
        order,
        canSendNotification,
        notificationSentAt,
      ];
}