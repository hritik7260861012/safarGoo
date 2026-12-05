import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_badge.dart';
import '../../../core/widgets/brand_logo.dart';
import '../../../core/widgets/illustrations.dart';
import 'package:go_router/go_router.dart';

/// A two-column authentication layout with a branded side panel.
class AuthShell extends StatelessWidget {
  const AuthShell({
    super.key,
    required this.title,
    required this.subtitle,
    required this.form,
    required this.footer,
    this.badgeKey = 'common.uiPreview',
  });

  final String title;
  final String subtitle;
  final Widget form;
  final Widget footer;
  final String badgeKey;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final bool isDesktop = MediaQuery.sizeOf(context).width >= 950;

    final Widget formColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (!isDesktop) ...<Widget>[
          BrandLogo(
            markSize: 36,
            compact: true,
            onTap: () => context.go(AppRoutes.home),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
        AppBadge(
          label: l10n.get(badgeKey),
          tone: AppBadgeTone.accent,
          dense: true,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(title, style: theme.textTheme.headlineMedium),
        const SizedBox(height: AppSpacing.xs),
        Text(
          subtitle,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            height: 1.5,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        form,
        const SizedBox(height: AppSpacing.lg),
        footer,
      ],
    );

    final Widget side = Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: AppColors.heroGradient,
        ),
      ),
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  BrandLogo(
                    markSize: 38,
                    light: true,
                    onTap: () => context.go(AppRoutes.home),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        l10n.get('app.tagline'),
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 360),
                        child: Text(
                          l10n.get('home.about.body'),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: Colors.white.withValues(alpha: 0.78),
                            height: 1.6,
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
                ],
              ),
            ),
          ),
          Positioned(
            right: -40,
            top: 80,
            child: Icon(
              Icons.travel_explore_rounded,
              size: 260,
              color: Colors.white.withValues(alpha: 0.06),
            ),
          ),
        ],
      ),
    );

    if (isDesktop) {
      return Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1080, maxHeight: 720),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.xl),
              child: Row(
                children: <Widget>[
                  Expanded(flex: 4, child: side),
                  Expanded(
                    flex: 6,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(AppSpacing.xxl),
                      child: Center(child: formColumn),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xl,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxFormWidth),
          child: formColumn,
        ),
      ),
    );
  }
}

/// Small helper used by auth screens to render the offline artwork inline.
class AuthArtBanner extends StatelessWidget {
  const AuthArtBanner({super.key, this.height = 160});

  final double height;

  @override
  Widget build(BuildContext context) {
    return OnboardingArt(index: 1, height: height);
  }
}
