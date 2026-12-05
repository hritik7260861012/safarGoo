import 'package:flutter_test/flutter_test.dart';
import 'package:safargoo/app/app.dart';
import 'package:safargoo/core/constants/app_routes.dart';
import 'package:safargoo/services/app_settings_controller.dart';

void main() {
  testWidgets('home screen renders the brand promise', (
    WidgetTester tester,
  ) async {
    final AppSettingsController settings = AppSettingsController();
    await tester.pumpWidget(
      SafargooApp(settings: settings, initialLocation: AppRoutes.home),
    );
    await tester.pumpAndSettle();

    expect(find.text('SAFARGOO'), findsWidgets);
    expect(find.text('Your Journey, Your Way.'), findsWidgets);
  });
}
