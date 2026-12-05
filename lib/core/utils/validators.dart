import '../localization/app_localizations.dart';

/// Form validators with localized messages.
abstract final class Validators {
  static String? requiredField(
    String? value,
    AppLocalizations l10n, {
    String? message,
  }) {
    if (value == null || value.trim().isEmpty) {
      return message ?? l10n.get('validation.required');
    }
    return null;
  }

  static String? name(String? value, AppLocalizations l10n) {
    final String? required = requiredField(value, l10n);
    if (required != null) return required;
    final String trimmed = value!.trim();
    if (trimmed.length < 2) return l10n.get('validation.name');
    final RegExp pattern = RegExp(r"^[A-Za-z\u0900-\u097F][A-Za-z\u0900-\u097F .'\-]*$");
    if (!pattern.hasMatch(trimmed)) return l10n.get('validation.name');
    return null;
  }

  static String? email(String? value, AppLocalizations l10n) {
    final String? required = requiredField(value, l10n);
    if (required != null) return required;
    final RegExp pattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]{2,}$');
    if (!pattern.hasMatch(value!.trim())) {
      return l10n.get('validation.email');
    }
    return null;
  }

  static String? mobile(String? value, AppLocalizations l10n) {
    final String? required = requiredField(value, l10n);
    if (required != null) return required;
    String digits = value!.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.startsWith('91') && digits.length == 12) {
      digits = digits.substring(2);
    }
    if (digits.startsWith('0') && digits.length == 11) {
      digits = digits.substring(1);
    }
    if (!RegExp(r'^[6-9][0-9]{9}$').hasMatch(digits)) {
      return l10n.get('validation.mobile');
    }
    return null;
  }

  static String? password(String? value, AppLocalizations l10n) {
    final String? required = requiredField(value, l10n);
    if (required != null) return required;
    if (value!.length < 8) return l10n.get('validation.password');
    return null;
  }

  static String? confirmPassword(
    String? value,
    String? original,
    AppLocalizations l10n,
  ) {
    final String? required = requiredField(value, l10n);
    if (required != null) return required;
    if (value != original) return l10n.get('validation.confirm');
    return null;
  }

  static String? pincode(String? value, AppLocalizations l10n) {
    final String? required = requiredField(value, l10n);
    if (required != null) return required;
    if (!RegExp(r'^[1-9][0-9]{5}$').hasMatch(value!.trim())) {
      return l10n.get('validation.pincode');
    }
    return null;
  }

  static String? positiveNumber(String? value, AppLocalizations l10n) {
    final String? required = requiredField(value, l10n);
    if (required != null) return required;
    final double? parsed = double.tryParse(value!.trim());
    if (parsed == null || parsed <= 0) {
      return l10n.get('validation.number');
    }
    return null;
  }

  static String? optionalPositiveNumber(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) return null;
    return positiveNumber(value, l10n);
  }

  static String? minLength(
    String? value,
    int min,
    AppLocalizations l10n,
  ) {
    if (value == null || value.trim().length < min) {
      return l10n.get('validation.minLength', params: <String, String>{
        'count': '$min',
      });
    }
    return null;
  }

  static String? requiredDate(DateTime? value, AppLocalizations l10n) {
    if (value == null) return l10n.get('validation.date');
    return null;
  }
}
