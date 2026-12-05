import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_routes.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_dialog.dart';
import '../../core/widgets/app_page_header.dart';
import '../../core/widgets/demo_notice.dart';
import '../../core/widgets/responsive_container.dart';
import '../../services/app_settings_controller.dart';
import '../../services/app_settings_scope.dart';
import '../../services/localization_service.dart';

/// App preferences: language, theme, preview notification toggles and links.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _bookingUpdates = true;
  bool _offers = false;
  bool _accountActivity = true;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final AppSettingsController settings = AppSettingsScope.of(context);

    return ResponsiveContainer(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          AppPageHeader(
            eyebrow: l10n.get('common.settings'),
            title: l10n.get('settings.title'),
            subtitle: l10n.get('settings.subtitle'),
          ),
          const SizedBox(height: AppSpacing.md),
          DemoNotice(message: l10n.get('settings.demoNotice'), dense: true),
          const SizedBox(height: AppSpacing.lg),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final Widget language = AppSectionCard(
                title: l10n.get('settings.language'),
                description: l10n.get('settings.languageDesc'),
                child: Column(
                  children: LocalizationService.supportedLocales
                      .map(
                        (Locale locale) => ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(
                            locale.languageCode == settings.locale.languageCode
                                ? Icons.radio_button_checked_rounded
                                : Icons.radio_button_unchecked_rounded,
                            color:
                                locale.languageCode == settings.locale.languageCode
                                    ? theme.colorScheme.primary
                                    : theme.colorScheme.onSurfaceVariant,
                          ),
                          title: Text(
                            LocalizationService.languageName(locale),
                            style: theme.textTheme.bodyMedium,
                          ),
                          subtitle: Text(
                            LocalizationService.languageNameEnglish(locale),
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          onTap: () => settings.setLocale(locale),
                        ),
                      )
                      .toList(growable: false),
                ),
              );

              final Widget appearance = AppSectionCard(
                title: l10n.get('settings.theme'),
                description: l10n.get('settings.themeDesc'),
                child: Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: <Widget>[
                    ChoiceChip(
                      avatar: const Icon(Icons.light_mode_outlined, size: 17),
                      label: Text(l10n.get('common.light')),
                      selected: settings.themeMode == ThemeMode.light,
                      onSelected: (_) =>
                          settings.setThemeMode(ThemeMode.light),
                    ),
                    ChoiceChip(
                      avatar: const Icon(Icons.dark_mode_outlined, size: 17),
                      label: Text(l10n.get('common.dark')),
                      selected: settings.themeMode == ThemeMode.dark,
                      onSelected: (_) =>
                          settings.setThemeMode(ThemeMode.dark),
                    ),
                    ChoiceChip(
                      avatar:
                          const Icon(Icons.brightness_auto_outlined, size: 17),
                      label: Text(l10n.get('common.systemDefault')),
                      selected: settings.themeMode == ThemeMode.system,
                      onSelected: (_) =>
                          settings.setThemeMode(ThemeMode.system),
                    ),
                  ],
                ),
              );

              final Widget notifications = AppSectionCard(
                title: l10n.get('settings.notifications'),
                description: l10n.get('settings.notificationsDesc'),
                child: Column(
                  children: <Widget>[
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      value: _bookingUpdates,
                      title: Text(l10n.get('settings.notifBooking')),
                      subtitle:
                          Text(l10n.get('settings.notifBookingDesc')),
                      onChanged: (bool value) {
                        setState(() => _bookingUpdates = value);
                        showPreviewSnackBar(
                          context,
                          l10n.get('settings.saved'),
                        );
                      },
                    ),
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      value: _offers,
                      title: Text(l10n.get('settings.notifPromotions')),
                      subtitle:
                          Text(l10n.get('settings.notifPromotionsDesc')),
                      onChanged: (bool value) {
                        setState(() => _offers = value);
                        showPreviewSnackBar(
                          context,
                          l10n.get('settings.saved'),
                        );
                      },
                    ),
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      value: _accountActivity,
                      title: Text(l10n.get('settings.notifAccount')),
                      subtitle:
                          Text(l10n.get('settings.notifAccountDesc')),
                      onChanged: (bool value) {
                        setState(() => _accountActivity = value);
                        showPreviewSnackBar(
                          context,
                          l10n.get('settings.saved'),
                        );
                      },
                    ),
                  ],
                ),
              );

              final Widget legal = AppSectionCard(
                title: l10n.get('settings.legal'),
                child: Column(
                  children: <Widget>[
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.description_outlined, size: 20),
                      title: Text(l10n.get('settings.terms')),
                      trailing: const Icon(Icons.chevron_right_rounded, size: 18),
                      onTap: () => context.go(AppRoutes.terms),
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.privacy_tip_outlined, size: 20),
                      title: Text(l10n.get('settings.privacy')),
                      trailing: const Icon(Icons.chevron_right_rounded, size: 18),
                      onTap: () => context.go(AppRoutes.privacy),
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.info_outline_rounded, size: 20),
                      title: Text(l10n.get('settings.about')),
                      trailing: const Icon(Icons.chevron_right_rounded, size: 18),
                      onTap: () => context.go(AppRoutes.about),
                    ),
                  ],
                ),
              );

              final Widget account = AppSectionCard(
                title: l10n.get('settings.account'),
                description: l10n.get('settings.accountDesc'),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        AppBadge(
                          label: l10n.get('settings.preview'),
                          tone: AppBadgeTone.accent,
                          dense: true,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: Text(
                            l10n.get(
                              'settings.version',
                              params: <String, String>{
                                'version': AppConstants.version,
                              },
                            ),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: AppButton(
                            label: l10n.get('common.login'),
                            icon: Icons.login_rounded,
                            variant: AppButtonVariant.outline,
                            onPressed: () => context.go(AppRoutes.login),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: AppButton(
                            label: l10n.get('common.register'),
                            icon: Icons.person_add_alt_1_outlined,
                            onPressed: () => context.go(AppRoutes.register),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppButton(
                      label: l10n.get('settings.reset'),
                      icon: Icons.restart_alt_rounded,
                      variant: AppButtonVariant.text,
                      onPressed: () async {
                        await settings.resetPreferences();
                        if (!context.mounted) return;
                        showPreviewSnackBar(
                          context,
                          l10n.get('settings.resetDone'),
                        );
                      },
                    ),
                  ],
                ),
              );

              if (constraints.maxWidth < 900) {
                return Column(
                  children: <Widget>[
                    language,
                    const SizedBox(height: AppSpacing.md),
                    appearance,
                    const SizedBox(height: AppSpacing.md),
                    notifications,
                    const SizedBox(height: AppSpacing.md),
                    legal,
                    const SizedBox(height: AppSpacing.md),
                    account,
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: Column(
                      children: <Widget>[
                        language,
                        const SizedBox(height: AppSpacing.md),
                        appearance,
                        const SizedBox(height: AppSpacing.md),
                        notifications,
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(
                    child: Column(
                      children: <Widget>[
                        account,
                        const SizedBox(height: AppSpacing.md),
                        legal,
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }
}
