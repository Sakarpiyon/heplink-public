import 'package:equatable/equatable.dart';

class FollowModel extends Equatable {
  const FollowModel({
    required this.followerId,
    required this.followedId,
    required this.createdAt,
  });

  final String followerId;
  final String followedId;
  final DateTime createdAt;

  @override
  List<Object?> get props => [followerId, followedId, createdAt];
}
