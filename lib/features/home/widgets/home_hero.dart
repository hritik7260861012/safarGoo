import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/widgets/app_badge.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/illustrations.dart';
import '../../../core/widgets/responsive_container.dart';

/// The marketing hero: brand promise, calls to action and offline artwork.
class HomeHero extends StatelessWidget {
  const HomeHero({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final bool isDesktop = MediaQuery.sizeOf(context).width >= 900;

    final Widget copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        AppBadge(
          label: l10n.get('home.hero.badge'),
          tone: AppBadgeTone.primary,
          icon: Icons.auto_awesome_rounded,
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          l10n.get('home.hero.title'),
          style: theme.textTheme.displaySmall?.copyWith(
            height: 1.08,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Text(
            l10n.get('home.hero.subtitle'),
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.6,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: <Widget>[
            AppButton(
              label: l10n.get('home.hero.explore'),
              icon: Icons.directions_car_outlined,
              onPressed: () => context.go(AppRoutes.cars),
            ),
            AppButton(
              label: l10n.get('home.hero.howItWorks'),
              icon: Icons.play_circle_outline_rounded,
              variant: AppButtonVariant.outline,
              onPressed: () => _scrollToHow(context),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        Wrap(
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.xs,
          children: <Widget>[
            _Chip(label: l10n.get('home.hero.chip1')),
            _Chip(label: l10n.get('home.hero.chip2')),
            _Chip(label: l10n.get('home.hero.chip3')),
          ],
        ),
      ],
    );

    final Widget art = Stack(
      children: <Widget>[
        HeroArt(height: isDesktop ? 460 : 320),
        Positioned(
          left: AppSpacing.md,
          right: AppSpacing.md,
          bottom: AppSpacing.md,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.22),
              borderRadius: BorderRadius.circular(AppRadius.sm),
              border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
            ),
            child: Row(
              children: <Widget>[
                const Icon(
                  Icons.info_outline_rounded,
                  size: 15,
                  color: Colors.white,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    l10n.get('home.hero.cardNote'),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.lg, bottom: AppSpacing.xl),
      child: ResponsiveContainer(
        child: isDesktop
            ? Row(
                children: <Widget>[
                  Expanded(flex: 5, child: copy),
                  const SizedBox(width: AppSpacing.xxl),
                  Expanded(flex: 5, child: art),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  copy,
                  const SizedBox(height: AppSpacing.xl),
                  art,
                ],
              ),
      ),
    );
  }

  static void _scrollToHow(BuildContext context) {
    final ScrollableState? state = Scrollable.maybeOf(context);
    state?.position.animateTo(
      state.position.maxScrollExtent * 0.45,
      duration: AppConstants.medium,
      curve: Curves.easeOutCubic,
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(
          Icons.check_circle_rounded,
          size: 16,
          color: theme.colorScheme.primary,
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
