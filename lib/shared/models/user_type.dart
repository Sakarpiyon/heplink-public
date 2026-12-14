enum UserType {
  followerFree('Kullanıcı (Ücretsiz)', 'follower_free'),
  followerPaid('Kullanıcı (Ücretli)', 'follower_paid'),
  creatorStandard('İçerik Üreticisi (Standart)', 'creator_standard'),
  creatorPro('İçerik Üreticisi (Pro)', 'creator_pro'),
  adminFull('Tam Yetkili Admin', 'admin_full'),
  adminModerator('Moderasyon Admin', 'admin_moderator');

  const UserType(this.displayName, this.value);
  
  final String displayName;
  final String value;

  // User permissions
  bool get canCreateLinks => [
    UserType.creatorStandard,
    UserType.creatorPro,
  ].contains(this);

  bool get canFollowCreators => [
    UserType.followerPaid,
  ].contains(this);

  bool get canSendFeedback => [
    UserType.followerPaid,
    UserType.creatorStandard,
    UserType.creatorPro,
  ].contains(this);

  bool get canReceiveFeedback => [
    UserType.creatorPro,
    UserType.adminFull,
    UserType.adminModerator,
  ].contains(this);

  bool get canChooseUsername => [
    UserType.followerPaid,
    UserType.creatorPro,
    UserType.adminFull,
    UserType.adminModerator,
  ].contains(this);

  bool get hasPublicProfile => [
    UserType.creatorPro,
  ].contains(this);

  bool get canSeeAllLinkHistory => [
    UserType.followerPaid,
    UserType.creatorStandard,
    UserType.creatorPro,
    UserType.adminFull,
    UserType.adminModerator,
  ].contains(this);

  bool get canSendNotifications => [
    UserType.creatorPro,
    UserType.adminFull,
    UserType.adminModerator,
  ].contains(this);

  bool get canViewAllProfiles => [
    UserType.adminFull,
    UserType.adminModerator,
  ].contains(this);

  bool get canDeleteContent => [
    UserType.adminFull,
  ].contains(this);

  bool get canModifyMemberships => [
    UserType.adminFull,
  ].contains(this);

  int get maxActiveLinks {
    switch (this) {
      case UserType.creatorStandard:
        return 3;
      case UserType.creatorPro:
        return -1; // Unlimited
      default:
        return 0;
    }
  }

  int get aboutMaxCharacters {
    switch (this) {
      case UserType.creatorStandard:
        return 250;
      case UserType.creatorPro:
        return 500;
      default:
        return 0;
    }
  }

  bool get requiresAdWait => [
    UserType.followerFree,
  ].contains(this);

  bool get canViewLinkStats => [
    UserType.creatorStandard,
    UserType.creatorPro,
    UserType.adminFull,
    UserType.adminModerator,
  ].contains(this);

  bool get canViewAllLinkStats => [
    UserType.creatorPro,
    UserType.adminFull,
    UserType.adminModerator,
  ].contains(this);

  bool get canExportReports => [
    UserType.creatorPro,
  ].contains(this);

  bool get canRecoverDeletedLinks => [
    UserType.creatorPro,
  ].contains(this);
}

enum MembershipStatus {
  active('Aktif'),
  expired('Süresi Dolmuş'),
  suspended('Askıda'),
  cancelled('İptal Edilmiş');

  const MembershipStatus(this.displayName);
  final String displayName;
}