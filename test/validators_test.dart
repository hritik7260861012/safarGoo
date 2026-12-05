import 'package:flutter_test/flutter_test.dart';
import 'package:safargoo/core/localization/app_localizations.dart';
import 'package:safargoo/core/utils/validators.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const AppLocalizations l10n = AppLocalizations(Locale('en'));

  group('requiredField', () {
    test('rejects null and blank values', () {
      expect(Validators.requiredField(null, l10n), isNotNull);
      expect(Validators.requiredField('   ', l10n), isNotNull);
    });

    test('accepts non-empty values', () {
      expect(Validators.requiredField('Jaipur', l10n), isNull);
    });
  });

  group('email', () {
    test('accepts valid addresses', () {
      expect(Validators.email('traveller@example.com', l10n), isNull);
      expect(Validators.email('a.b+tag@mail.co.in', l10n), isNull);
    });

    test('rejects invalid addresses', () {
      expect(Validators.email('not-an-email', l10n), isNotNull);
      expect(Validators.email('missing@domain', l10n), isNotNull);
      expect(Validators.email('', l10n), isNotNull);
    });
  });

  group('mobile', () {
    test('accepts Indian mobile formats', () {
      expect(Validators.mobile('9876543210', l10n), isNull);
      expect(Validators.mobile('+91 98765 43210', l10n), isNull);
      expect(Validators.mobile('09876543210', l10n), isNull);
    });

    test('rejects invalid numbers', () {
      expect(Validators.mobile('12345', l10n), isNotNull);
      expect(Validators.mobile('1234567890', l10n), isNotNull);
      expect(Validators.mobile('abcdefghij', l10n), isNotNull);
    });
  });

  group('password', () {
    test('requires eight characters', () {
      expect(Validators.password('short', l10n), isNotNull);
      expect(Validators.password('longenough', l10n), isNull);
    });

    test('confirm must match', () {
      expect(Validators.confirmPassword('abcdefgh', 'abcdefgh', l10n), isNull);
      expect(Validators.confirmPassword('abcdefgi', 'abcdefgh', l10n), isNotNull);
    });
  });

  group('pincode', () {
    test('accepts six digit Indian PIN codes', () {
      expect(Validators.pincode('302001', l10n), isNull);
    });

    test('rejects invalid PIN codes', () {
      expect(Validators.pincode('012345', l10n), isNotNull);
      expect(Validators.pincode('12345', l10n), isNotNull);
      expect(Validators.pincode('ABCDEF', l10n), isNotNull);
    });
  });

  group('name', () {
    test('accepts Latin and Devanagari names', () {
      expect(Validators.name('Aarav Sharma', l10n), isNull);
      expect(Validators.name('आरव शर्मा', l10n), isNull);
    });

    test('rejects short or numeric names', () {
      expect(Validators.name('A', l10n), isNotNull);
      expect(Validators.name('12345', l10n), isNotNull);
    });
  });

  group('numbers', () {
    test('positiveNumber requires a positive value', () {
      expect(Validators.positiveNumber('240', l10n), isNull);
      expect(Validators.positiveNumber('0', l10n), isNotNull);
      expect(Validators.positiveNumber('-4', l10n), isNotNull);
      expect(Validators.positiveNumber('abc', l10n), isNotNull);
    });

    test('optionalPositiveNumber allows empty values', () {
      expect(Validators.optionalPositiveNumber('', l10n), isNull);
      expect(Validators.optionalPositiveNumber('12', l10n), isNull);
      expect(Validators.optionalPositiveNumber('0', l10n), isNotNull);
    });
  });

  group('localized interpolation', () {
    test('get replaces named parameters', () {
      expect(
        l10n.get(
          'home.featured.seats',
          params: <String, String>{'count': '7'},
        ),
        '7 seats',
      );
    });

    test('unknown keys fall back to the key itself', () {
      expect(l10n.get('missing.key'), 'missing.key');
    });
  });
}
