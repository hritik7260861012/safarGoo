import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/constants/app_routes.dart';
import '../features/about/about_screen.dart';
import '../features/auth/forgot_password_screen.dart';
import '../features/auth/login_screen.dart';
import '../features/auth/register_screen.dart';
import '../features/booking/booking_history_screen.dart';
import '../features/booking/booking_screen.dart';
import '../features/cars/car_details_screen.dart';
import '../features/cars/car_listing_screen.dart';
import '../features/dashboards/admin_dashboard_screen.dart';
import '../features/dashboards/customer_dashboard_screen.dart';
import '../features/dashboards/master_admin_dashboard_screen.dart';
import '../features/dashboards/owner_dashboard_screen.dart';
import '../features/dashboards/partner_dashboard_screen.dart';
import '../features/errors/error_screen.dart';
import '../features/home/home_screen.dart';
import '../features/legal/legal_screen.dart';
import '../features/notifications/notifications_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/splash/splash_screen.dart';
import '../features/support/support_screen.dart';
import '../shared/widgets/app_shell.dart';

/// Builds the application router.
///
/// [initialLocation] is injectable so tests can open a specific screen without
/// waiting on the splash timer.
abstract final class AppRouter {
  static GoRouter create({String? initialLocation}) {
    return GoRouter(
      initialLocation: initialLocation ?? AppRoutes.splash,
      routes: <RouteBase>[
        GoRoute(
          path: AppRoutes.splash,
          builder: (BuildContext context, GoRouterState state) =>
              const SplashScreen(),
        ),
        GoRoute(
          path: AppRoutes.onboarding,
          builder: (BuildContext context, GoRouterState state) =>
              const OnboardingScreen(),
        ),
        ShellRoute(
          builder: (
            BuildContext context,
            GoRouterState state,
            Widget child,
          ) {
            return PublicShell(location: state.uri.path, child: child);
          },
          routes: <RouteBase>[
            GoRoute(
              path: AppRoutes.home,
              builder: (BuildContext context, GoRouterState state) =>
                  const HomeScreen(),
            ),
            GoRoute(
              path: AppRoutes.cars,
              builder: (BuildContext context, GoRouterState state) {
                final Map<String, String> query = state.uri.queryParameters;
                return CarListingScreen(
                  pickup: query['pickup'],
                  drop: query['drop'],
                  date: query['date'],
                  tripType: query['tripType'],
                  initialCategory: query['category'],
                  destination: query['destination'],
                );
              },
              routes: <RouteBase>[
                GoRoute(
                  path: ':id',
                  builder: (BuildContext context, GoRouterState state) =>
                      CarDetailsScreen(
                    carId: state.pathParameters['id'] ?? '',
                  ),
                ),
              ],
            ),
            GoRoute(
              path: AppRoutes.booking,
              builder: (BuildContext context, GoRouterState state) =>
                  BookingScreen(carId: state.uri.queryParameters['car']),
            ),
            GoRoute(
              path: AppRoutes.bookingHistory,
              builder: (BuildContext context, GoRouterState state) =>
                  const BookingHistoryScreen(),
            ),
            GoRoute(
              path: AppRoutes.profile,
              builder: (BuildContext context, GoRouterState state) =>
                  const ProfileScreen(),
            ),
            GoRoute(
              path: AppRoutes.notifications,
              builder: (BuildContext context, GoRouterState state) =>
                  const NotificationsScreen(),
            ),
            GoRoute(
              path: AppRoutes.settings,
              builder: (BuildContext context, GoRouterState state) =>
                  const SettingsScreen(),
            ),
            GoRoute(
              path: AppRoutes.about,
              builder: (BuildContext context, GoRouterState state) =>
                  const AboutScreen(),
            ),
            GoRoute(
              path: AppRoutes.support,
              builder: (BuildContext context, GoRouterState state) =>
                  const SupportScreen(),
            ),
            GoRoute(
              path: AppRoutes.terms,
              builder: (BuildContext context, GoRouterState state) =>
                  const LegalScreen(isPrivacy: false),
            ),
            GoRoute(
              path: AppRoutes.privacy,
              builder: (BuildContext context, GoRouterState state) =>
                  const LegalScreen(isPrivacy: true),
            ),
            GoRoute(
              path: AppRoutes.login,
              builder: (BuildContext context, GoRouterState state) =>
                  const LoginScreen(),
            ),
            GoRoute(
              path: AppRoutes.register,
              builder: (BuildContext context, GoRouterState state) =>
                  const RegisterScreen(),
            ),
            GoRoute(
              path: AppRoutes.forgotPassword,
              builder: (BuildContext context, GoRouterState state) =>
                  const ForgotPasswordScreen(),
            ),
          ],
        ),
        GoRoute(
          path: AppRoutes.customerDashboard,
          builder: (BuildContext context, GoRouterState state) =>
              const CustomerDashboardScreen(),
        ),
        GoRoute(
          path: AppRoutes.ownerDashboard,
          builder: (BuildContext context, GoRouterState state) =>
              const OwnerDashboardScreen(),
        ),
        GoRoute(
          path: AppRoutes.partnerDashboard,
          builder: (BuildContext context, GoRouterState state) =>
              const PartnerDashboardScreen(),
        ),
        GoRoute(
          path: AppRoutes.adminDashboard,
          builder: (BuildContext context, GoRouterState state) =>
              const AdminDashboardScreen(),
        ),
        GoRoute(
          path: AppRoutes.masterAdminDashboard,
          builder: (BuildContext context, GoRouterState state) =>
              const MasterAdminDashboardScreen(),
        ),
      ],
      errorBuilder: (BuildContext context, GoRouterState state) =>
          ErrorScreen(path: state.uri.path),
    );
  }
}
