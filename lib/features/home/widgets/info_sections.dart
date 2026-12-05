import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../../core/widgets/app_badge.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/brand_logo.dart';
import '../../../core/widgets/responsive_container.dart';
import '../../../core/widgets/section_header.dart';

/// Four-step explanation of the intended journey.
class HowItWorksSection extends StatelessWidget {
  const HowItWorksSection({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final List<(String, String, IconData)> steps = <(String, String, IconData)>[
      (
        'home.how.step1.title',
        'home.how.step1.body',
        Icons.route_outlined,
      ),
      (
        'home.how.step2.title',
        'home.how.step2.body',
        Icons.directions_car_outlined,
      ),
      (
        'home.how.step3.title',
        'home.how.step3.body',
        Icons.receipt_long_outlined,
      ),
      (
        'home.how.step4.title',
        'home.how.step4.body',
        Icons.landscape_outlined,
      ),
    ];

    return Container(
      width: double.infinity,
      color: isDark ? Colors.transparent : AppColors.surfaceMuted,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: ResponsiveContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SectionHeader(
              eyebrow: l10n.get('home.how.eyebrow'),
              title: l10n.get('home.how.title'),
              subtitle: l10n.get('home.how.subtitle'),
            ),
            const SizedBox(height: AppSpacing.lg),
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final int columns = Responsive.gridColumns(
                  constraints.maxWidth,
                  mobile: 1,
                  tablet: 2,
                  desktop: 4,
                  wide: 4,
                );
                final double itemWidth = Responsive.gridItemWidth(
                  constraints.maxWidth,
                  columns: columns,
                );
                return Wrap(
                  spacing: AppSpacing.md,
                  runSpacing: AppSpacing.md,
                  children: List<Widget>.generate(steps.length, (int index) {
                    final (String titleKey, String bodyKey, IconData icon) =
                        steps[index];
                    return SizedBox(
                      width: itemWidth,
                      child: AppCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                Container(
                                  height: 42,
                                  width: 42,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary
                                        .withValues(alpha: 0.1),
                                    borderRadius:
                                        BorderRadius.circular(AppRadius.sm),
                                  ),
                                  child: Icon(
                                    icon,
                                    size: 21,
                                    color: AppColors.primary,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  '${index + 1}'.padLeft(2, '0'),
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall
                                      ?.copyWith(
                                        color: AppColors.border,
                                        fontWeight: FontWeight.w700,
                                      ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              l10n.get(titleKey),
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              l10n.get(bodyKey),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                                    height: 1.5,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Five benefit tiles explaining the product promise.
class WhyChooseSection extends StatelessWidget {
  const WhyChooseSection({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    final List<(String, String, IconData)> benefits =
        <(String, String, IconData)>[
      (
        'home.why.benefit1.title',
        'home.why.benefit1.body',
        Icons.search_rounded,
      ),
      (
        'home.why.benefit2.title',
        'home.why.benefit2.body',
        Icons.visibility_outlined,
      ),
      (
        'home.why.benefit3.title',
        'home.why.benefit3.body',
        Icons.category_outlined,
      ),
      (
        'home.why.benefit4.title',
        'home.why.benefit4.body',
        Icons.support_agent_rounded,
      ),
      (
        'home.why.benefit5.title',
        'home.why.benefit5.body',
        Icons.public_rounded,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: ResponsiveContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SectionHeader(
              eyebrow: l10n.get('home.why.eyebrow'),
              title: l10n.get('home.why.title'),
              subtitle: l10n.get('home.why.subtitle'),
            ),
            const SizedBox(height: AppSpacing.lg),
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final int columns = Responsive.gridColumns(
                  constraints.maxWidth,
                  mobile: 1,
                  tablet: 2,
                  desktop: 3,
                  wide: 3,
                );
                final double itemWidth = Responsive.gridItemWidth(
                  constraints.maxWidth,
                  columns: columns,
                );
                return Wrap(
                  spacing: AppSpacing.md,
                  runSpacing: AppSpacing.md,
                  children: List<Widget>.generate(benefits.length, (int index) {
                    final (String titleKey, String bodyKey, IconData icon) =
                        benefits[index];
                    return SizedBox(
                      width: itemWidth,
                      child: AppCard(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                              height: 40,
                              width: 40,
                              decoration: BoxDecoration(
                                color: AppColors.accentSoft,
                                borderRadius:
                                    BorderRadius.circular(AppRadius.sm),
                              ),
                              child: Icon(
                                icon,
                                size: 20,
                                color: AppColors.accentDeep,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    l10n.get(titleKey),
                                    style: theme.textTheme.titleSmall,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    l10n.get(bodyKey),
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// A support teaser with a short FAQ and a link to the support page.
class SupportPreviewSection extends StatelessWidget {
  const SupportPreviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    return Container(
      width: double.infinity,
      color: Theme.of(context).brightness == Brightness.dark
          ? Colors.transparent
          : AppColors.surfaceMuted,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: ResponsiveContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SectionHeader(
              eyebrow: l10n.get('home.support.eyebrow'),
              title: l10n.get('home.support.title'),
              subtitle: l10n.get('home.support.subtitle'),
              action: AppButton(
                label: l10n.get('home.support.visit'),
                icon: Icons.arrow_forward_rounded,
                variant: AppButtonVariant.outline,
                onPressed: () => context.go(AppRoutes.support),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final Widget help = AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(AppRadius.sm),
                            ),
                            child: const Icon(
                              Icons.menu_book_outlined,
                              size: 20,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              l10n.get('home.support.helpCenter'),
                              style: theme.textTheme.titleSmall,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        l10n.get('home.support.helpCenterBody'),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      const Divider(),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        children: <Widget>[
                          Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              color: AppColors.accentSoft,
                              borderRadius: BorderRadius.circular(AppRadius.sm),
                            ),
                            child: const Icon(
                              Icons.support_agent_rounded,
                              size: 20,
                              color: AppColors.accentDeep,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              l10n.get('home.support.contact'),
                              style: theme.textTheme.titleSmall,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        l10n.get('home.support.contactBody'),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                );

                final Widget faq = AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        l10n.get('home.support.faq'),
                        style: theme.textTheme.titleSmall,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      _FaqTile(
                        question: l10n.get('home.support.faq1.q'),
                        answer: l10n.get('home.support.faq1.a'),
                      ),
                      _FaqTile(
                        question: l10n.get('home.support.faq2.q'),
                        answer: l10n.get('home.support.faq2.a'),
                      ),
                      _FaqTile(
                        question: l10n.get('home.support.faq3.q'),
                        answer: l10n.get('home.support.faq3.a'),
                        isLast: true,
                      ),
                    ],
                  ),
                );

                if (constraints.maxWidth < 900) {
                  return Column(
                    children: <Widget>[
                      help,
                      const SizedBox(height: AppSpacing.md),
                      faq,
                    ],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(flex: 2, child: help),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(flex: 3, child: faq),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _FaqTile extends StatelessWidget {
  const _FaqTile({
    required this.question,
    required this.answer,
    this.isLast = false,
  });

  final String question;
  final String answer;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      childrenPadding: const EdgeInsets.only(bottom: AppSpacing.sm),
      shape: const Border(),
      collapsedShape: const Border(),
      title: Text(question, style: theme.textTheme.bodyMedium),
      children: <Widget>[
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            answer,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.55,
            ),
          ),
        ),
      ],
    );
  }
}

/// A short about block with brand positioning and a call to action.
class AboutPreviewSection extends StatelessWidget {
  const AboutPreviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    final Widget copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          l10n.get('home.about.eyebrow').toUpperCase(),
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.primary,
            letterSpacing: 1.4,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          l10n.get('home.about.title'),
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          l10n.get('home.about.body'),
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            height: 1.65,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        for (final String key in <String>[
          'home.about.point1',
          'home.about.point2',
          'home.about.point3',
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xs),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Icon(
                  Icons.check_circle_rounded,
                  size: 18,
                  color: AppColors.primary,
                ),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    l10n.get(key),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: AppSpacing.md),
        AppButton(
          label: l10n.get('home.about.learnMore'),
          icon: Icons.arrow_forward_rounded,
          variant: AppButtonVariant.outline,
          onPressed: () => context.go(AppRoutes.about),
        ),
      ],
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: ResponsiveContainer(
        child: AppCard(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              if (constraints.maxWidth < 800) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    copy,
                    const SizedBox(height: AppSpacing.xl),
                    const _AboutArt(),
                  ],
                );
              }
              return Row(
                children: <Widget>[
                  Expanded(flex: 5, child: copy),
                  const SizedBox(width: AppSpacing.xl),
                  const Expanded(flex: 4, child: _AboutArt()),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _AboutArt extends StatelessWidget {
  const _AboutArt();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: Container(
        height: 260,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: AppColors.heroGradient,
          ),
        ),
        child: Stack(
          children: <Widget>[
            Positioned(
              right: -30,
              bottom: -30,
              child: Icon(
                Icons.explore_rounded,
                size: 220,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child:
                        const BrandLogo(markSize: 36, light: true, compact: true),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      AppBadge(
                        label: l10n.get('footer.phase'),
                        tone: AppBadgeTone.accent,
                        dense: true,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        l10n.get('app.tagline'),
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
