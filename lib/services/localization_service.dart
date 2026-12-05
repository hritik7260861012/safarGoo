import 'package:material_ui/material_ui.dart';

import '../core/localization/app_localizations.dart';

/// Centralizes localization wiring so the app and tests share one setup.
abstract final class LocalizationService {
  static const List<Locale> supportedLocales = AppLocalizations.supportedLocales;

  /// App strings first, followed by the Material/Cupertino/Widgets delegates
  /// provided by the UI package.
  static final List<LocalizationsDelegate<dynamic>> delegates =
      <LocalizationsDelegate<dynamic>>[
    AppLocalizations.delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  static Locale? fromCode(String? code) {
    if (code == null) return null;
    for (final Locale locale in supportedLocales) {
      if (locale.languageCode == code) return locale;
    }
    return null;
  }

  /// Human-readable language name, always shown in its own script.
  static String languageName(Locale locale) =>
      locale.languageCode == 'hi' ? 'हिन्दी' : 'English';

  static String languageNameEnglish(Locale locale) =>
      locale.languageCode == 'hi' ? 'Hindi' : 'English';
}
