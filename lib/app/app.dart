import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/theme/app_theme.dart';
import '../services/app_settings_controller.dart';
import '../services/app_settings_scope.dart';
import '../services/localization_service.dart';
import 'app_router.dart';

/// The root SAFARGOO application.
///
/// Phase 1 is a local-only UI preview: there is no authentication, backend or
/// payment integration. Language and theme preferences persist on the device.
class SafargooApp extends StatefulWidget {
  const SafargooApp({
    super.key,
    required this.settings,
    this.initialLocation,
  });

  final AppSettingsController settings;
  final String? initialLocation;

  @override
  State<SafargooApp> createState() => _SafargooAppState();
}

class _SafargooAppState extends State<SafargooApp> {
  late final GoRouter _router = AppRouter.create(
    initialLocation: widget.initialLocation,
  );

  @override
  Widget build(BuildContext context) {
    return AppSettingsScope(
      controller: widget.settings,
      child: AnimatedBuilder(
        animation: widget.settings,
        builder: (BuildContext context, Widget? _) {
          return MaterialApp.router(
            title: 'SAFARGOO',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: widget.settings.themeMode,
            locale: widget.settings.locale,
            supportedLocales: LocalizationService.supportedLocales,
            localizationsDelegates: LocalizationService.delegates,
            routerConfig: _router,
            builder: (BuildContext context, Widget? child) {
              // Clamp text scaling to keep the premium layout stable without
              // ignoring accessibility settings entirely.
              final MediaQueryData media = MediaQuery.of(context);
              return MediaQuery(
                data: media.copyWith(
                  textScaler: media.textScaler.clamp(
                    minScaleFactor: 0.9,
                    maxScaleFactor: 1.3,
                  ),
                ),
                child: child ?? const SizedBox.shrink(),
              );
            },
          );
        },
      ),
    );
  }
}
