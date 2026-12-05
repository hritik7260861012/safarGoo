import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_routes.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_page_header.dart';
import '../../core/widgets/brand_logo.dart';
import '../../core/widgets/demo_notice.dart';
import '../../core/widgets/responsive_container.dart';
import '../../models/user_role.dart';

/// Public about page describing the product direction and Phase 1 scope.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    final List<(String, String, IconData)> values =
        <(String, String, IconData)>[
      (
        'about.values.v1.title',
        'about.values.v1.body',
        Icons.visibility_outlined,
      ),
      (
        'about.values.v2.title',
        'about.values.v2.body',
        Icons.workspace_premium_outlined,
      ),
      (
        'about.values.v3.title',
        'about.values.v3.body',
        Icons.public_rounded,
      ),
    ];

    return ResponsiveContainer(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          AppPageHeader(
            eyebrow: l10n.get('common.about'),
            title: l10n.get('about.title'),
            subtitle: l10n.get('about.subtitle'),
          ),
          const SizedBox(height: AppSpacing.lg),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.xl),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.xl),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: AppColors.heroGradient,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: BrandLogo(markSize: 40, light: true, compact: true),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 720),
                    child: Text(
                      l10n.get('about.mission.body'),
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        height: 1.45,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppBadge(
                    label: l10n.get('footer.phase'),
                    tone: AppBadgeTone.accent,
                    dense: true,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppSectionCard(
            title: l10n.get('about.mission.title'),
            child: Text(
              l10n.get('about.mission.body'),
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.7),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            l10n.get('about.values.title'),
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: AppSpacing.md),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final int columns = constraints.maxWidth < 700 ? 1 : 3;
              final double width =
                  (constraints.maxWidth - AppSpacing.md * (columns - 1)) /
                      columns;
              return Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.md,
                children: values
                    .map(
                      ((String, String, IconData) value) => SizedBox(
                        width: width,
                        child: AppCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                height: 42,
                                width: 42,
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withValues(alpha: 0.1),
                                  borderRadius:
                                      BorderRadius.circular(AppRadius.sm),
                                ),
                                child: Icon(
                                  value.$3,
                                  size: 21,
                                  color: AppColors.primary,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                l10n.get(value.$1),
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                l10n.get(value.$2),
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                  height: 1.55,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(growable: false),
              );
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          AppSectionCard(
            title: l10n.get('about.phase.title'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.get('about.phase.body'),
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.7),
                ),
                const SizedBox(height: AppSpacing.md),
                DemoNotice(message: l10n.get('about.disclaimer'), dense: true),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppSectionCard(
            title: l10n.get('common.roleDashboards'),
            description: l10n.get('common.previewNotice'),
            child: Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: UserRole.values
                  .map(
                    (UserRole role) => OutlinedButton.icon(
                      onPressed: () => context.go(role.dashboardPath),
                      icon: Icon(role.icon, size: 17),
                      label: Text(l10n.get(role.labelKey)),
                    ),
                  )
                  .toList(growable: false),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: <Widget>[
              Expanded(
                child: AppButton(
                  label: l10n.get('common.exploreCars'),
                  icon: Icons.directions_car_outlined,
                  onPressed: () => context.go(AppRoutes.cars),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: AppButton(
                  label: l10n.get('common.support'),
                  icon: Icons.support_agent_rounded,
                  variant: AppButtonVariant.outline,
                  onPressed: () => context.go(AppRoutes.support),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }
}
