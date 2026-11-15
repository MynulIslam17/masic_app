class ApiConstants {
 static const String baseUrl = 'https://api.masicgeneration.com';
  //local url
 // static const String baseUrl = 'https://mihad4173.ssh.bd';

  static const Map<String, dynamic> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  /// AUTH ──────────────────────────────────────────────
  static const String login = '/api/v1/auth/login';
  static const String register = '/api/v1/auth/create';
  static const String forgot = '/api/v1/auth/forget-password';
  static const String otpVerify = '/api/v1/auth/verify-otp';
  static const String resetPassword = '/api/v1/auth/reset-password';
  static const String changePassword = '/api/v1/auth/change-password';




  /// USER ──────────────────────────────────────────────
  static const String userProfile = '/api/v1/users/me';
  static const String deleteMe = '/api/v1/users/me';
  static const String userProfileUpdate = '/api/v1/users/edit-profile';
  static const String usersProfile = '/api/v1/users';
  static String deleteUserByAdmin(String userId) => '/api/v1/super-admin/users/$userId';
  static String addMember(String userId,String motherId) => '/api/v1/member/add-child/$userId/$motherId';
  static String updateRole(String userId) => '/api/v1/super-admin/role/update/$userId';
  static String blockUser(String userId) => '/api/v1/super-admin/block-unblock/$userId';




  /// ─── Announcement Marker ───────────────────────────
  static const String announcementBase = '/api/v1/announcement';
  static String announcements(int page, int limit) => '$announcementBase?page=$page&limit=$limit';
  static String myAnnouncements(int page, int limit) => '/api/v1/announcement/my-requests?page=$page&limit=$limit';
  static const String myAnnouncementsPath = '/api/v1/announcement/my-requests';
  static String announcementCreate = '/api/v1/announcement/create';
  static String announcementStatus(String announcementId) => '/api/v1/announcement/$announcementId';
  static String announcementDelete(String announcementId) => '/api/v1/announcement/$announcementId/delete';




  /// ─── poll Marker ───────────────────────────
  static String polls(int page, int limit) => '/api/v1/poll/?page=$page&limit=$limit';
  static String pollAns(String pollId) => '/api/v1/poll/$pollId/answer';
  static String pollDetails(String pollId) => '/api/v1/poll/$pollId/answers';
  static String pollResults(String pollId) => '/api/v1/poll/$pollId/results';
  static String pollDelete(String pollId) => '/api/v1/poll/$pollId/delete';
  static const String pollCreate = '/api/v1/poll/create';




  /// request ──────────────────────────────────────────────
  static const String requests = '/api/v1/request';
  static const String requestCreate = '/api/v1/request/create';
  static  String requestStatus(String requestId) => '/api/v1/super-admin/requests/update/$requestId';




  /// notification ──────────────────────────────────────────────
  static String notifications(int page, int limit) =>
      '/api/v1/notification?page=$page&limit=$limit';

  /// banner ──────────────────────────────────────────────
  static const String banner = '/api/v1/banner/';
  static const String bannerAll = '/api/v1/banner/all';
  static const String bannerCreate = '/api/v1/banner/upload';
  static  String bannerDelete(String bannerId) => '/api/v1/banner/$bannerId/delete';




  /// tree ──────────────────────────────────────────────
  static const String tree = '/api/v1/tree/full';
  static  String treeUserDetails(String userID) => '/api/v1/tree/$userID';
  static String deleteUser(String userId) => '/api/v1/member/remove-child/$userId';
  static  String motherTreeSelect(String userId) => '/api/v1/member/choose-mother/$userId';
  static const String motherTrees = '/api/v1/member/mother-trees';





  /// Dashboard ──────────────────────────────────────────────

  static const String dashboard = '/api/v1/super-admin/stats';











  /// chach inpoint ──────────────────────────────────────────────

  static const String searchHistoryKey = 'search_history';
  static const String cacheUserProfile = 'user/me';
  static const String cacheUsersProfile = 'users/me';
  static const String cacheAdminProfile = 'users/admin';
  static const String cachePlacedUsers = 'users/placed';
  static const String cacheAnnouncements = 'announcements';
  static const String cacheAnnouncementFeed = 'announcements_feed_v1';
  static const String cacheInProgressAnnouncements = 'announcements_in_progress';
  // Separate approved data from the legacy cache, which could contain requests.
  static const String cacheApprovedAnnouncements = 'announcements_approved';
  static const String cachePendingAnnouncements = 'announcements_pending';
  static const String cacheDeclinedAnnouncements = 'announcements_declined';
  // The previous personal cache could contain public items from pagination.
  static const String cacheMyAnnouncements = 'announcements_my_v2';
  static const String cachePolls = 'poll';
  static const String cacheRequests = 'requests';
  static const String cacheBanner = 'banner';
  static const String cacheNotifications = 'notifications';
  static const String cacheTree = 'tree';
  static const String cacheDashboard = 'dashboard';
  static const String privacyPolicy = '/api/v1/privacy';
  static const String aboutUs = '/api/v1/about';
  static const String termsAndCondition = '/api/v1/terms';
}
