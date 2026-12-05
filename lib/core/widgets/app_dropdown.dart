import 'package:material_ui/material_ui.dart';

/// A select option used by [AppDropdownField].
class AppDropdownOption<T> {
  const AppDropdownOption({required this.value, required this.label});

  final T value;
  final String label;
}

/// A form dropdown with consistent decoration and validation support.
class AppDropdownField<T> extends StatelessWidget {
  const AppDropdownField({
    super.key,
    required this.options,
    required this.onChanged,
    this.initialValue,
    this.label,
    this.hint,
    this.prefixIcon,
    this.validator,
    this.isRequired = false,
    this.enabled = true,
  });

  final List<AppDropdownOption<T>> options;
  final ValueChanged<T?> onChanged;
  final T? initialValue;
  final String? label;
  final String? hint;
  final IconData? prefixIcon;
  final String? Function(T?)? validator;
  final bool isRequired;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      initialValue: initialValue,
      isExpanded: true,
      items: options
          .map(
            (AppDropdownOption<T> option) => DropdownMenuItem<T>(
              value: option.value,
              child: Text(
                option.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          )
          .toList(growable: false),
      onChanged: enabled ? onChanged : null,
      validator: validator,
      decoration: InputDecoration(
        labelText: label == null
            ? null
            : isRequired
                ? '$label *'
                : label,
        hintText: hint,
        prefixIcon: prefixIcon == null ? null : Icon(prefixIcon, size: 20),
      ),
    );
  }
}
