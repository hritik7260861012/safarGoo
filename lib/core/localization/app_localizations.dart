import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';

/// Lightweight, dependency-free localization for SAFARGOO.
///
/// Strings are stored as key/value maps per locale. Widgets never hardcode
/// user-visible copy; they call [get] with a stable key. Both locale maps are
/// validated for key parity in the test suite.
class AppLocalizations {
  const AppLocalizations(this.locale);

  final Locale locale;

  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
  ];

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static AppLocalizations of(BuildContext context) {
    final AppLocalizations? instance =
        Localizations.of<AppLocalizations>(context, AppLocalizations);
    assert(
      instance != null,
      'AppLocalizations.of() was called without the delegate installed.',
    );
    return instance ?? const AppLocalizations(Locale('en'));
  }

  bool get isHindi => locale.languageCode == 'hi';

  String get languageCode => isHindi ? 'hi' : 'en';

  Map<String, String> get _strings =>
      isHindi ? appStringsHi : appStringsEn;

  /// Returns a localized string, optionally interpolating `{placeholder}`
  /// tokens with [params].
  String get(String key, {Map<String, String>? params}) {
    String value = _strings[key] ?? appStringsEn[key] ?? key;
    if (params != null && params.isNotEmpty) {
      for (final MapEntry<String, String> entry in params.entries) {
        value = value.replaceAll('{${entry.key}}', entry.value);
      }
    }
    return value;
  }

  bool hasKey(String key) => _strings.containsKey(key);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => AppLocalizations.supportedLocales.any(
        (Locale supported) => supported.languageCode == locale.languageCode,
      );

  @override
  Future<AppLocalizations> load(Locale locale) =>
      SynchronousFuture<AppLocalizations>(AppLocalizations(locale));

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) =>
      false;
}
