import 'package:flutter_test/flutter_test.dart';
import 'package:safargoo/core/localization/app_localizations_en.dart';
import 'package:safargoo/core/localization/app_localizations_hi.dart';

void main() {
  group('Localization maps', () {
    test('English and Hindi have identical keys', () {
      final Set<String> en = appStringsEn.keys.toSet();
      final Set<String> hi = appStringsHi.keys.toSet();

      expect(
        hi.difference(en),
        isEmpty,
        reason: 'Hindi has keys missing from English',
      );
      expect(
        en.difference(hi),
        isEmpty,
        reason: 'English has keys missing from Hindi',
      );
    });

    test('no value is empty', () {
      for (final MapEntry<String, String> entry in appStringsEn.entries) {
        expect(entry.value.trim(), isNotEmpty, reason: 'en: ${entry.key}');
      }
      for (final MapEntry<String, String> entry in appStringsHi.entries) {
        expect(entry.value.trim(), isNotEmpty, reason: 'hi: ${entry.key}');
      }
    });

    test('interpolation placeholders match across locales', () {
      final RegExp placeholder = RegExp(r'\{([a-zA-Z0-9_]+)\}');

      Set<String> tokens(String value) => placeholder
          .allMatches(value)
          .map((RegExpMatch match) => match.group(1)!)
          .toSet();

      for (final String key in appStringsEn.keys) {
        expect(
          tokens(appStringsHi[key]!),
          tokens(appStringsEn[key]!),
          reason: 'placeholder mismatch for "$key"',
        );
      }
    });
  });
}
