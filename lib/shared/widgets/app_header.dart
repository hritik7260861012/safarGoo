import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_routes.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/utils/responsive_utils.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/brand_logo.dart';
import 'language_selector.dart';

/// The responsive public header used across marketing and account screens.
class AppHeader extends StatelessWidget {
  const AppHeader({
    super.key,
    required this.currentPath,
    required this.onMenuTap,
  });

  final String currentPath;
  final VoidCallback onMenuTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppLocalizations l10n = AppLocalizations.of(context);
    final double width = MediaQuery.sizeOf(context).width;
    final bool isDesktop = width >= 1000;
    final bool isTablet = width >= 600 && width < 1000;
    final bool isMobile = width < 600;

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: isMobile ? 64 : 74,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.pagePadding(width),
            ),
            child: Row(
              children: <Widget>[
                if (isDesktop) ...<Widget>[
                  BrandLogo(
                    markSize: 38,
                    onTap: () => context.go(AppRoutes.home),
                  ),
                  const SizedBox(width: AppSpacing.xl),
                  _HeaderLink(
                    label: l10n.get('common.home'),
                    path: AppRoutes.home,
                    currentPath: currentPath,
                  ),
                  _HeaderLink(
                    label: l10n.get('common.exploreCars'),
                    path: AppRoutes.cars,
                    currentPath: currentPath,
                  ),
                  _HeaderLink(
                    label: l10n.get('common.about'),
                    path: AppRoutes.about,
                    currentPath: currentPath,
                  ),
                  _HeaderLink(
                    label: l10n.get('common.support'),
                    path: AppRoutes.support,
                    currentPath: currentPath,
                  ),
                  const Spacer(),
                ] else
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: BrandLogo(
                          markSize: isMobile ? 34 : 38,
                          compact: isMobile,
                          onTap: () => context.go(AppRoutes.home),
                        ),
                      ),
                    ),
                  ),
                LanguageSelector(
                  showLabel: width >= 1200,
                  iconOnly: isMobile,
                ),
                if (isDesktop) ...<Widget>[
                  const SizedBox(width: AppSpacing.xs),
                  TextButton(
                    onPressed: () => context.go(AppRoutes.login),
                    child: Text(l10n.get('common.login')),
                  ),
                  const SizedBox(width: AppSpacing.xxs),
                  FilledButton(
                    onPressed: () => context.go(AppRoutes.register),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 42),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                    ),
                    child: Text(l10n.get('common.register')),
                  ),
                ] else if (isTablet) ...<Widget>[
                  const SizedBox(width: AppSpacing.xs),
                  TextButton(
                    onPressed: () => context.go(AppRoutes.login),
                    child: Text(l10n.get('common.login')),
                  ),
                  const SizedBox(width: AppSpacing.xxs),
                  AppIconButton(
                    icon: Icons.menu_rounded,
                    tooltip: l10n.get('common.openMenu'),
                    onPressed: onMenuTap,
                  ),
                ] else
                  AppIconButton(
                    icon: Icons.menu_rounded,
                    tooltip: l10n.get('common.openMenu'),
                    onPressed: onMenuTap,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HeaderLink extends StatelessWidget {
  const _HeaderLink({
    required this.label,
    required this.path,
    required this.currentPath,
  });

  final String label;
  final String path;
  final String currentPath;

  bool get _selected {
    if (path == AppRoutes.home) return currentPath == AppRoutes.home;
    return currentPath == path || currentPath.startsWith('$path/');
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return TextButton(
      onPressed: () => context.go(path),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
        minimumSize: const Size(0, 44),
        foregroundColor:
            _selected ? theme.colorScheme.primary : theme.colorScheme.onSurface,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            label,
            style: theme.textTheme.labelLarge?.copyWith(
              color: _selected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurface,
              fontWeight: _selected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          AnimatedContainer(
            duration: AppConstants.fast,
            height: 2,
            width: _selected ? 18 : 0,
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
          ),
        ],
      ),
    );
  }
}
