import 'package:equatable/equatable.dart';

enum MembershipAudience { follower, creator }

enum MembershipTier { freemium, premium }

enum MembershipStatus { active, passive }

class MembershipModel extends Equatable {
  const MembershipModel({
    required this.id,
    required this.audience,
    required this.tier,
    required this.title,
    required this.description,
    required this.price,
    required this.totalUrl,
    required this.commercial,
    required this.status,
  });

  final String id;
  final MembershipAudience audience;
  final MembershipTier tier;
  final String title;
  final String description;
  final double price;
  final int totalUrl;
  final bool commercial;
  final MembershipStatus status;

  bool get isActive => status == MembershipStatus.active;

  @override
  List<Object?> get props => [
        id,
        audience,
        tier,
        title,
        description,
        price,
        totalUrl,
        commercial,
        status,
      ];
}

class UserMembership extends Equatable {
  const UserMembership({
    required this.id,
    required this.membershipId,
    required this.userId,
    required this.isActive,
    required this.totalUrl,
    required this.renewalDate,
  });

  final String id;
  final String membershipId;
  final String userId;
  final bool isActive;
  final int totalUrl;
  final DateTime renewalDate;

  @override
  List<Object?> get props => [id, membershipId, userId, isActive, totalUrl, renewalDate];
}
