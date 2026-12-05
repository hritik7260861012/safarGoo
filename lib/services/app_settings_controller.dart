import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists the user's locale, theme mode and onboarding completion locally.
///
/// Phase 1 has no account backend; these preferences are the only state that
/// survives a restart and they never leave the device.
class AppSettingsController extends ChangeNotifier {
  AppSettingsController({SharedPreferences? preferences})
      // ignore: prefer_initializing_formals
      : _preferences = preferences {
    _restore();
  }

  static const String _localeKey = 'safargoo.locale';
  static const String _themeKey = 'safargoo.theme_mode';
  static const String _onboardingKey = 'safargoo.onboarding_completed';

  final SharedPreferences? _preferences;

  Locale _locale = const Locale('en');
  ThemeMode _themeMode = ThemeMode.system;
  bool _onboardingCompleted = false;

  Locale get locale => _locale;
  ThemeMode get themeMode => _themeMode;
  bool get onboardingCompleted => _onboardingCompleted;

  bool get isHindi => _locale.languageCode == 'hi';

  void _restore() {
    final SharedPreferences? prefs = _preferences;
    if (prefs == null) return;

    final String? code = prefs.getString(_localeKey);
    if (code == 'hi' || code == 'en') {
      _locale = Locale(code!);
    }

    final String? theme = prefs.getString(_themeKey);
    _themeMode = switch (theme) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };

    _onboardingCompleted = prefs.getBool(_onboardingKey) ?? false;
  }

  Future<void> setLocale(Locale locale) async {
    if (locale.languageCode == _locale.languageCode) return;
    if (locale.languageCode != 'en' && locale.languageCode != 'hi') return;
    _locale = Locale(locale.languageCode);
    notifyListeners();
    await _preferences?.setString(_localeKey, _locale.languageCode);
  }

  Future<void> toggleLanguage() =>
      setLocale(isHindi ? const Locale('en') : const Locale('hi'));

  Future<void> setThemeMode(ThemeMode mode) async {
    if (mode == _themeMode) return;
    _themeMode = mode;
    notifyListeners();
    await _preferences?.setString(_themeKey, mode.name);
  }

  Future<void> completeOnboarding() async {
    if (_onboardingCompleted) return;
    _onboardingCompleted = true;
    notifyListeners();
    await _preferences?.setBool(_onboardingKey, true);
  }

  Future<void> resetPreferences() async {
    _locale = const Locale('en');
    _themeMode = ThemeMode.system;
    notifyListeners();
    await _preferences?.remove(_localeKey);
    await _preferences?.remove(_themeKey);
  }
}
