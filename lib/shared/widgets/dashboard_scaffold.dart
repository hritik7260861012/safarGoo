import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/utils/responsive_utils.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/brand_logo.dart';
import '../../core/widgets/demo_notice.dart';
import '../../models/dashboard_module.dart';
import '../../models/user_role.dart';
import 'dashboard_sidebar.dart';
import 'language_selector.dart';

/// The responsive shell for all five role dashboards.
///
/// On desktop it renders a persistent sidebar; on mobile and tablet it uses a
/// drawer. The selected module is local UI state — no authorization is implied.
class DashboardScaffold extends StatefulWidget {
  const DashboardScaffold({
    super.key,
    required this.role,
    required this.modules,
  });

  final UserRole role;
  final List<DashboardModule> modules;

  @override
  State<DashboardScaffold> createState() => _DashboardScaffoldState();
}

class _DashboardScaffoldState extends State<DashboardScaffold> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();
  int _selectedIndex = 0;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _select(int index) {
    setState(() => _selectedIndex = index);
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  String get _titleKey => switch (widget.role) {
        UserRole.customer => 'dash.customer.title',
        UserRole.carOwner => 'dash.owner.title',
        UserRole.partner => 'dash.partner.title',
        UserRole.admin => 'dash.admin.title',
        UserRole.masterAdmin => 'dash.master.title',
      };

  String get _subtitleKey => switch (widget.role) {
        UserRole.customer => 'dash.customer.subtitle',
        UserRole.carOwner => 'dash.owner.subtitle',
        UserRole.partner => 'dash.partner.subtitle',
        UserRole.admin => 'dash.admin.subtitle',
        UserRole.masterAdmin => 'dash.master.subtitle',
      };

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final DashboardModule module = widget.modules[_selectedIndex];
    final bool isDesktop = MediaQuery.sizeOf(context).width >= 1000;

    if (isDesktop) {
      return Scaffold(
        body: Row(
          children: <Widget>[
            DashboardSidebar(
              role: widget.role,
              modules: widget.modules,
              selectedIndex: _selectedIndex,
              onSelect: _select,
            ),
            Expanded(
              child: Column(
                children: <Widget>[
                  _DashboardTopBar(
                    role: widget.role,
                    module: module,
                    titleKey: _titleKey,
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      controller: _scrollController,
                      child: _DashboardContent(
                        role: widget.role,
                        module: module,
                        subtitleKey: _subtitleKey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      key: _scaffoldKey,
      drawer: Drawer(
        width: 300,
        child: DashboardSidebar(
          role: widget.role,
          modules: widget.modules,
          selectedIndex: _selectedIndex,
          onSelect: (int index) {
            Navigator.of(context).pop();
            _select(index);
          },
          onNavigate: () => Navigator.of(context).maybePop(),
        ),
      ),
      appBar: AppBar(
        leading: IconButton(
          tooltip: l10n.get('common.openMenu'),
          icon: const Icon(Icons.menu_rounded),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
        title: Row(
          children: <Widget>[
            const BrandMark(size: 28),
            const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: Text(
                l10n.get(_titleKey),
                style: Theme.of(context).textTheme.titleSmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: <Widget>[
          const Padding(
            padding: EdgeInsets.only(right: AppSpacing.xs),
            child: LanguageSelector(iconOnly: true),
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: _DashboardContent(
          role: widget.role,
          module: module,
          subtitleKey: _subtitleKey,
        ),
      ),
    );
  }
}

class _DashboardTopBar extends StatelessWidget {
  const _DashboardTopBar({
    required this.role,
    required this.module,
    required this.titleKey,
  });

  final UserRole role;
  final DashboardModule module;
  final String titleKey;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final String demoName = l10n.get('profile.demoName');
    final String initials = demoName
        .split(' ')
        .where((String part) => part.isNotEmpty)
        .take(2)
        .map((String part) => part.substring(0, 1))
        .join();

    return Container(
      height: 66,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      child: Row(
        children: <Widget>[
          Icon(
            Icons.space_dashboard_outlined,
            size: 16,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 6),
          Text(
            l10n.get(titleKey),
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 6),
          Icon(
            Icons.chevron_right_rounded,
            size: 16,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              l10n.get(module.labelKey),
              style: theme.textTheme.labelLarge,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Spacer(),
          AppBadge(
            label: l10n.get('dash.badge'),
            tone: AppBadgeTone.accent,
            dense: true,
          ),
          const SizedBox(width: AppSpacing.sm),
          const LanguageSelector(iconOnly: true),
          const SizedBox(width: AppSpacing.sm),
          Tooltip(
            message: l10n.get('common.profile'),
            child: CircleAvatar(
              radius: 17,
              backgroundColor: role.accent.withValues(alpha: 0.14),
              child: Text(
                initials,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: role.accent,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent({
    required this.role,
    required this.module,
    required this.subtitleKey,
  });

  final UserRole role;
  final DashboardModule module;
  final String subtitleKey;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final double width = MediaQuery.sizeOf(context).width;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppConstants.maxContentWidth,
        ),
        child: Padding(
          padding: EdgeInsets.all(Responsive.pagePadding(width)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  Text(
                    l10n.get(module.labelKey),
                    style: theme.textTheme.headlineMedium,
                  ),
                  if (module.descriptionKey != null)
                    Text(
                      l10n.get(module.descriptionKey!),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                l10n.get(subtitleKey),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              DemoNotice(
                message: l10n.get('dash.demoNotice'),
                dense: true,
              ),
              const SizedBox(height: AppSpacing.lg),
              module.builder(context),
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}
