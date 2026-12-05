import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_routes.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/brand_logo.dart';
import '../../models/user_role.dart';
import 'language_selector.dart';

/// The navigation drawer used on mobile and tablet.
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key, required this.currentPath});

  final String currentPath;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    return Drawer(
      child: SafeArea(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.xs,
                AppSpacing.sm,
              ),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: BrandLogo(
                      markSize: 36,
                      onTap: () => _go(context, AppRoutes.home),
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.get('common.closeMenu'),
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs,
                  vertical: AppSpacing.sm,
                ),
                children: <Widget>[
                  _DrawerLink(
                    icon: Icons.home_outlined,
                    label: l10n.get('common.home'),
                    path: AppRoutes.home,
                    currentPath: currentPath,
                  ),
                  _DrawerLink(
                    icon: Icons.directions_car_outlined,
                    label: l10n.get('common.exploreCars'),
                    path: AppRoutes.cars,
                    currentPath: currentPath,
                  ),
                  _DrawerLink(
                    icon: Icons.receipt_long_outlined,
                    label: l10n.get('common.bookings'),
                    path: AppRoutes.bookingHistory,
                    currentPath: currentPath,
                  ),
                  _DrawerLink(
                    icon: Icons.person_outline_rounded,
                    label: l10n.get('common.profile'),
                    path: AppRoutes.profile,
                    currentPath: currentPath,
                  ),
                  _DrawerLink(
                    icon: Icons.notifications_none_rounded,
                    label: l10n.get('common.notifications'),
                    path: AppRoutes.notifications,
                    currentPath: currentPath,
                  ),
                  _DrawerLink(
                    icon: Icons.settings_outlined,
                    label: l10n.get('common.settings'),
                    path: AppRoutes.settings,
                    currentPath: currentPath,
                  ),
                  const Divider(height: AppSpacing.lg),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    child: Text(
                      l10n.get('common.roleDashboardsPreview').toUpperCase(),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ),
                  ...UserRole.values.map(
                    (UserRole role) => _DrawerLink(
                      icon: role.icon,
                      label: l10n.get(role.labelKey),
                      path: role.dashboardPath,
                      currentPath: currentPath,
                      accent: role.accent,
                    ),
                  ),
                  const Divider(height: AppSpacing.lg),
                  _DrawerLink(
                    icon: Icons.info_outline_rounded,
                    label: l10n.get('common.about'),
                    path: AppRoutes.about,
                    currentPath: currentPath,
                  ),
                  _DrawerLink(
                    icon: Icons.support_agent_rounded,
                    label: l10n.get('common.support'),
                    path: AppRoutes.support,
                    currentPath: currentPath,
                  ),
                  const Divider(height: AppSpacing.lg),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            l10n.get('common.language'),
                            style: theme.textTheme.labelLarge,
                          ),
                        ),
                        const LanguageSelector(showLabel: true),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                    ),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => _go(context, AppRoutes.login),
                            child: Text(l10n.get('common.login')),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: FilledButton(
                            onPressed: () => _go(context, AppRoutes.register),
                            child: Text(l10n.get('common.register')),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: <Widget>[
                  AppBadge(
                    label: l10n.get('footer.phase'),
                    tone: AppBadgeTone.accent,
                    dense: true,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      l10n.get('common.previewNotice'),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static void _go(BuildContext context, String path) {
    final GoRouter router = GoRouter.of(context);
    Navigator.of(context).pop();
    router.go(path);
  }
}

class _DrawerLink extends StatelessWidget {
  const _DrawerLink({
    required this.icon,
    required this.label,
    required this.path,
    required this.currentPath,
    this.accent,
  });

  final IconData icon;
  final String label;
  final String path;
  final String currentPath;
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool selected = path == AppRoutes.home
        ? currentPath == AppRoutes.home
        : currentPath == path || currentPath.startsWith('$path/');

    return ListTile(
      leading: Icon(
        icon,
        size: 22,
        color: selected
            ? theme.colorScheme.primary
            : (accent ?? theme.colorScheme.onSurfaceVariant),
      ),
      title: Text(
        label,
        style: theme.textTheme.bodyMedium?.copyWith(
          fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          color: selected ? theme.colorScheme.primary : null,
        ),
      ),
      selected: selected,
      selectedTileColor: theme.colorScheme.primary.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(borderRadius: AppRadius.smAll),
      onTap: () => AppDrawer._go(context, path),
    );
  }
}

/// The mobile bottom navigation for the public area.
class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({super.key, required this.currentPath});

  final String currentPath;

  int get _selectedIndex {
    if (currentPath.startsWith(AppRoutes.cars)) return 1;
    if (currentPath.startsWith(AppRoutes.bookingHistory) ||
        currentPath.startsWith(AppRoutes.booking)) {
      return 2;
    }
    if (currentPath.startsWith(AppRoutes.profile) ||
        currentPath.startsWith(AppRoutes.settings) ||
        currentPath.startsWith(AppRoutes.notifications)) {
      return 3;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          top: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      child: SafeArea(
        top: false,
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (int index) {
            switch (index) {
              case 0:
                context.go(AppRoutes.home);
              case 1:
                context.go(AppRoutes.cars);
              case 2:
                context.go(AppRoutes.bookingHistory);
              case 3:
                context.go(AppRoutes.profile);
            }
          },
          destinations: <Widget>[
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home_rounded),
              label: l10n.get('common.home'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.directions_car_outlined),
              selectedIcon: const Icon(Icons.directions_car_rounded),
              label: l10n.get('common.exploreCars'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.receipt_long_outlined),
              selectedIcon: const Icon(Icons.receipt_long_rounded),
              label: l10n.get('common.bookings'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.person_outline_rounded),
              selectedIcon: const Icon(Icons.person_rounded),
              label: l10n.get('common.profile'),
            ),
          ],
        ),
      ),
    );
  }
}
