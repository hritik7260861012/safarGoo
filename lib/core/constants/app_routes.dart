/// Central route paths. Keeping them in one place avoids string drift between
/// navigation widgets and the router.
abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String home = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  static const String cars = '/cars';
  static const String booking = '/booking';
  static const String bookingHistory = '/booking-history';
  static const String profile = '/profile';
  static const String notifications = '/notifications';
  static const String settings = '/settings';
  static const String about = '/about';
  static const String support = '/support';
  static const String terms = '/terms';
  static const String privacy = '/privacy';

  static const String customerDashboard = '/dashboard/customer';
  static const String ownerDashboard = '/dashboard/car-owner';
  static const String partnerDashboard = '/dashboard/partner';
  static const String adminDashboard = '/dashboard/admin';
  static const String masterAdminDashboard = '/dashboard/master-admin';

  static String carDetails(String id) => '/cars/$id';

  static const List<String> dashboardPaths = <String>[
    customerDashboard,
    ownerDashboard,
    partnerDashboard,
    adminDashboard,
    masterAdminDashboard,
  ];
}
