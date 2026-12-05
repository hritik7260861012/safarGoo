import 'package:flutter_test/flutter_test.dart';
import 'package:safargoo/app/app.dart';
import 'package:safargoo/core/constants/app_routes.dart';
import 'package:safargoo/core/localization/app_localizations_hi.dart';
import 'package:safargoo/services/app_settings_controller.dart';
import 'package:material_ui/material_ui.dart';

Future<void> _pumpApp(
  WidgetTester tester, {
  required String location,
  required AppSettingsController settings,
  Size size = const Size(1280, 900),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    SafargooApp(settings: settings, initialLocation: location),
  );
  await tester.pumpAndSettle();
}

void main() {
  group('Public routes render without layout errors', () {
    final Map<String, Size> routes = <String, Size>{
      AppRoutes.home: const Size(1280, 900),
      AppRoutes.cars: const Size(1280, 900),
      AppRoutes.booking: const Size(1280, 900),
      AppRoutes.bookingHistory: const Size(1280, 900),
      AppRoutes.profile: const Size(1280, 900),
      AppRoutes.notifications: const Size(1280, 900),
      AppRoutes.settings: const Size(1280, 900),
      AppRoutes.about: const Size(1280, 900),
      AppRoutes.support: const Size(1280, 900),
      AppRoutes.terms: const Size(1280, 900),
      AppRoutes.privacy: const Size(1280, 900),
      AppRoutes.login: const Size(1280, 900),
      AppRoutes.register: const Size(1280, 900),
      AppRoutes.forgotPassword: const Size(1280, 900),
    };

    for (final MapEntry<String, Size> route in routes.entries) {
      testWidgets('renders ${route.key}', (WidgetTester tester) async {
        await _pumpApp(
          tester,
          location: route.key,
          settings: AppSettingsController(),
          size: route.value,
        );
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('Dashboards render without layout errors', () {
    for (final String route in <String>[
      AppRoutes.customerDashboard,
      AppRoutes.ownerDashboard,
      AppRoutes.partnerDashboard,
      AppRoutes.adminDashboard,
      AppRoutes.masterAdminDashboard,
    ]) {
      testWidgets('renders $route', (WidgetTester tester) async {
        await _pumpApp(
          tester,
          location: route,
          settings: AppSettingsController(),
        );
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('Responsive breakpoints', () {
    for (final Size size in <Size>[
      const Size(320, 640),
      const Size(390, 844),
      const Size(768, 1024),
      const Size(1440, 900),
    ]) {
      testWidgets('home has no overflow at ${size.width.toInt()}px', (
        WidgetTester tester,
      ) async {
        await _pumpApp(
          tester,
          location: AppRoutes.home,
          settings: AppSettingsController(),
          size: size,
        );
        expect(tester.takeException(), isNull);
      });

      testWidgets('settings has no overflow at ${size.width.toInt()}px', (
        WidgetTester tester,
      ) async {
        await _pumpApp(
          tester,
          location: AppRoutes.settings,
          settings: AppSettingsController(),
          size: size,
        );
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('Narrow phone layout (320px) across routes', () {
    final List<String> routes = <String>[
      AppRoutes.home,
      AppRoutes.cars,
      AppRoutes.booking,
      AppRoutes.bookingHistory,
      AppRoutes.profile,
      AppRoutes.notifications,
      AppRoutes.settings,
      AppRoutes.about,
      AppRoutes.support,
      AppRoutes.terms,
      AppRoutes.privacy,
      AppRoutes.login,
      AppRoutes.register,
      AppRoutes.forgotPassword,
      AppRoutes.customerDashboard,
      AppRoutes.ownerDashboard,
      AppRoutes.partnerDashboard,
      AppRoutes.adminDashboard,
      AppRoutes.masterAdminDashboard,
    ];

    for (final String route in routes) {
      testWidgets('$route fits at 320px', (WidgetTester tester) async {
        await _pumpApp(
          tester,
          location: route,
          settings: AppSettingsController(),
          size: const Size(320, 640),
        );
        expect(tester.takeException(), isNull);
      });
    }
  });

  testWidgets('switching language to Hindi updates visible copy', (
    WidgetTester tester,
  ) async {
    final AppSettingsController settings = AppSettingsController();
    await _pumpApp(
      tester,
      location: AppRoutes.settings,
      settings: settings,
    );

    expect(settings.locale.languageCode, 'en');
    await settings.setLocale(const Locale('hi'));
    await tester.pumpAndSettle();

    expect(settings.locale.languageCode, 'hi');
    expect(find.text(appStringsHi['settings.title']!), findsWidgets);
  });

  testWidgets('unknown route shows the branded error page', (
    WidgetTester tester,
  ) async {
    await _pumpApp(
      tester,
      location: '/this-route-does-not-exist',
      settings: AppSettingsController(),
    );

    expect(find.textContaining('/this-route-does-not-exist'), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
