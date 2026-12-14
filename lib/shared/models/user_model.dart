import 'package:equatable/equatable.dart';

enum UserRole { user, influencer, admin }

enum UserTier { freemium, premium }

class UserModel extends Equatable {
  const UserModel({
    required this.id,
    required this.email,
    required this.username,
    required this.role,
    required this.tier,
    required this.createdAt,
    this.firstName,
    this.lastName,
    this.phone,
    this.bio,
    this.socialLinks = const {},
    this.profileImageUrl,
    this.followerCount = 0,
    this.totalClicks = 0,
    this.isActive = true,
  });

  final String id;
  final String? firstName;
  final String? lastName;
  final String email;
  final String? phone;
  final String username;
  final UserRole role;
  final UserTier tier;
  final DateTime createdAt;
  final String? bio;
  final Map<String, String> socialLinks;
  final String? profileImageUrl;
  final int followerCount;
  final int totalClicks;
  final bool isActive;

  String get displayName {
  final parts = [firstName, lastName]
    .where((part) => part != null && part.isNotEmpty)
    .map((part) => part!)
    .toList();
    if (parts.isNotEmpty) {
      return parts.join(' ');
    }
    return username;
  }

  bool get isCreator => role == UserRole.influencer;

  UserModel copyWith({
    String? firstName,
    String? lastName,
    String? phone,
    UserRole? role,
    UserTier? tier,
    String? bio,
    Map<String, String>? socialLinks,
    String? profileImageUrl,
    int? followerCount,
    int? totalClicks,
    bool? isActive,
  }) {
    return UserModel(
      id: id,
      email: email,
      username: username,
      createdAt: createdAt,
      role: role ?? this.role,
      tier: tier ?? this.tier,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phone: phone ?? this.phone,
      bio: bio ?? this.bio,
      socialLinks: socialLinks ?? this.socialLinks,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      followerCount: followerCount ?? this.followerCount,
      totalClicks: totalClicks ?? this.totalClicks,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  List<Object?> get props => [
        id,
        email,
        username,
        role,
        tier,
        createdAt,
        firstName,
        lastName,
        phone,
        bio,
        socialLinks,
        profileImageUrl,
        followerCount,
        totalClicks,
        isActive,
      ];
}
