import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/localization/app_localizations.dart';
import '../../services/app_settings_controller.dart';
import '../../services/app_settings_scope.dart';
import '../../services/localization_service.dart';

/// A compact language switcher used in headers and settings.
class LanguageSelector extends StatelessWidget {
  const LanguageSelector({
    super.key,
    this.showLabel = false,
    this.iconOnly = false,
    this.onSelected,
  });

  final bool showLabel;
  final bool iconOnly;
  final ValueChanged<Locale>? onSelected;

  @override
  Widget build(BuildContext context) {
    final AppSettingsController settings = AppSettingsScope.of(context);
    final AppLocalizations l10n = AppLocalizations.of(context);
    final Locale current = settings.locale;

    return PopupMenuButton<Locale>(
      tooltip: l10n.get('common.chooseLanguage'),
      initialValue: current,
      onSelected: (Locale locale) {
        settings.setLocale(locale);
        onSelected?.call(locale);
      },
      itemBuilder: (BuildContext context) => LocalizationService.supportedLocales
          .map(
            (Locale locale) => PopupMenuItem<Locale>(
              value: locale,
              child: Row(
                children: <Widget>[
                  Icon(
                    locale.languageCode == current.languageCode
                        ? Icons.check_circle_rounded
                        : Icons.circle_outlined,
                    size: 18,
                    color: locale.languageCode == current.languageCode
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 10),
                  Text(LocalizationService.languageName(locale)),
                ],
              ),
            ),
          )
          .toList(growable: false),
      child: Container(
        height: 40,
        padding: EdgeInsets.symmetric(horizontal: iconOnly ? 10 : 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Icon(Icons.language_rounded, size: 18),
            if (showLabel && !iconOnly) ...<Widget>[
              const SizedBox(width: 6),
              Text(
                LocalizationService.languageName(current),
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ],
            if (!iconOnly) ...<Widget>[
              const SizedBox(width: 2),
              const Icon(Icons.expand_more_rounded, size: 16),
            ],
          ],
        ),
      ),
    );
  }
}
