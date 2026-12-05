import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// A read-only date field that opens the Material date picker.
///
/// Implemented as a [FormField] so it participates in `Form.validate()` and
/// shows errors like any other input.
class AppDateField extends FormField<DateTime> {
  AppDateField({
    super.key,
    required String label,
    required ValueChanged<DateTime> onChanged,
    super.initialValue,
    DateTime? firstDate,
    DateTime? lastDate,
    String? hint,
    IconData? prefixIcon,
    bool isRequired = false,
    super.validator,
    bool enabled = true,
  }) : super(
          builder: (FormFieldState<DateTime> field) {
            final BuildContext context = field.context;
            final ThemeData theme = Theme.of(context);
            final Locale locale = Localizations.localeOf(context);
            final DateTime now = DateTime.now();
            final DateTime first = firstDate ?? now;
            final DateTime last = lastDate ?? now.add(const Duration(days: 730));
            final String display = field.value == null
                ? (hint ?? '')
                : DateFormat.yMMMd(locale.toLanguageTag()).format(field.value!);

            return InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: enabled
                  ? () async {
                      final DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: field.value ?? first,
                        firstDate: first,
                        lastDate: last,
                      );
                      if (picked != null) {
                        field.didChange(picked);
                        onChanged(picked);
                      }
                    }
                  : null,
              child: InputDecorator(
                isEmpty: field.value == null,
                decoration: InputDecoration(
                  labelText: isRequired ? '$label *' : label,
                  errorText: field.errorText,
                  enabled: enabled,
                  prefixIcon:
                      prefixIcon == null ? null : Icon(prefixIcon, size: 20),
                  suffixIcon: Icon(
                    Icons.calendar_month_outlined,
                    size: 20,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                child: Text(
                  display,
                  style: field.value == null
                      ? theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant
                              .withValues(alpha: 0.8),
                        )
                      : theme.textTheme.bodyMedium,
                ),
              ),
            );
          },
        );
}
