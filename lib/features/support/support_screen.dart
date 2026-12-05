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
import '../../core/widgets/demo_notice.dart';
import '../../core/widgets/responsive_container.dart';

/// Public support page. No contact details are invented.
class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    final List<(String, String)> faqs = <(String, String)>[
      ('home.support.faq1.q', 'home.support.faq1.a'),
      ('home.support.faq2.q', 'home.support.faq2.a'),
      ('home.support.faq3.q', 'home.support.faq3.a'),
    ];

    return ResponsiveContainer(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          AppPageHeader(
            eyebrow: l10n.get('common.support'),
            title: l10n.get('support.title'),
            subtitle: l10n.get('support.subtitle'),
            actions: <Widget>[
              AppButton(
                label: l10n.get('common.home'),
                icon: Icons.home_outlined,
                variant: AppButtonVariant.outline,
                onPressed: () => context.go(AppRoutes.home),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          DemoNotice(message: l10n.get('support.status.body'), dense: true),
          const SizedBox(height: AppSpacing.lg),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final Widget help = AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      height: 46,
                      width: 46,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                      ),
                      child: const Icon(
                        Icons.menu_book_outlined,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      l10n.get('support.helpCenter.title'),
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.get('support.helpCenter.body'),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        height: 1.55,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppButton(
                      label: l10n.get('common.viewAll'),
                      icon: Icons.arrow_forward_rounded,
                      variant: AppButtonVariant.text,
                      onPressed: () => context.go(AppRoutes.cars),
                    ),
                  ],
                ),
              );

              final Widget contact = AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      height: 46,
                      width: 46,
                      decoration: BoxDecoration(
                        color: AppColors.accentSoft,
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                      ),
                      child: const Icon(
                        Icons.support_agent_rounded,
                        color: AppColors.accentDeep,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      l10n.get('support.contact.title'),
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.get('support.contact.body'),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        height: 1.55,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const Icon(
                          Icons.schedule_outlined,
                          size: 16,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: AppSpacing.xxs),
                        Expanded(
                          child: Text(
                            l10n.get('support.response'),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );

              final Widget status = AppSectionCard(
                title: l10n.get('support.status.title'),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      l10n.get('support.status.body'),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: AppSpacing.xs,
                      children: <Widget>[
                        AppBadge(
                          label: l10n.get('dash.badge'),
                          tone: AppBadgeTone.accent,
                          dense: true,
                        ),
                        AppBadge(
                          label: l10n.get('common.notConnected'),
                          tone: AppBadgeTone.neutral,
                          dense: true,
                        ),
                      ],
                    ),
                  ],
                ),
              );

              if (constraints.maxWidth < 900) {
                return Column(
                  children: <Widget>[
                    help,
                    const SizedBox(height: AppSpacing.md),
                    contact,
                    const SizedBox(height: AppSpacing.md),
                    status,
                  ],
                );
              }
              return Column(
                children: <Widget>[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Expanded(child: help),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(child: contact),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  status,
                ],
              );
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          AppSectionCard(
            title: l10n.get('support.faq.title'),
            description: l10n.get('support.faq.subtitle'),
            child: Column(
              children: faqs
                  .map(
                    ((String, String) faq) => ExpansionTile(
                      tilePadding: EdgeInsets.zero,
                      shape: const Border(),
                      collapsedShape: const Border(),
                      title: Text(
                        l10n.get(faq.$1),
                        style: theme.textTheme.bodyMedium,
                      ),
                      children: <Widget>[
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding:
                                const EdgeInsets.only(bottom: AppSpacing.sm),
                            child: Text(
                              l10n.get(faq.$2),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                                height: 1.55,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                  .toList(growable: false),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }
}
