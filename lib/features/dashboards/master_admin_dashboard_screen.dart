import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_dialog.dart';
import '../../core/widgets/demo_notice.dart';
import '../../models/dashboard_module.dart';
import '../../models/user_role.dart';
import '../../shared/widgets/dashboard/dashboard_table.dart';
import '../../shared/widgets/dashboard/dashboard_widgets.dart';
import '../../shared/widgets/dashboard_scaffold.dart';

/// Master Admin workspace preview.
class MasterAdminDashboardScreen extends StatelessWidget {
  const MasterAdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    final List<DashboardModule> modules = <DashboardModule>[
      DashboardModule(
        id: 'overview',
        labelKey: 'dash.overview',
        icon: Icons.space_dashboard_outlined,
        builder: (BuildContext context) => DashboardOverview(
          role: UserRole.masterAdmin,
          stats: <DashboardStat>[
            DashboardStat(
              label: l10n.get('dash.master.totalAdmins'),
              value: '9',
              icon: Icons.admin_panel_settings_outlined,
              tone: DashboardTone.primary,
            ),
            DashboardStat(
              label: l10n.get('dash.master.activeAdmins'),
              value: '7',
              icon: Icons.verified_user_outlined,
              tone: DashboardTone.success,
            ),
            DashboardStat(
              label: l10n.get('dash.master.securityEvents'),
              value: '3',
              icon: Icons.security_outlined,
              tone: DashboardTone.warning,
            ),
            DashboardStat(
              label: l10n.get('dash.master.lastReview'),
              value: '02 Dec',
              icon: Icons.event_repeat_outlined,
              tone: DashboardTone.info,
            ),
          ],
          quickActions: <DashboardQuickAction>[
            DashboardQuickAction(
              label: l10n.get('dash.master.admins'),
              icon: Icons.manage_accounts_outlined,
              onTap: () => showPreviewSnackBar(
                context,
                l10n.get('dash.actionPreview'),
              ),
            ),
            DashboardQuickAction(
              label: l10n.get('dash.master.permissions'),
              icon: Icons.lock_person_outlined,
              onTap: () => showPreviewSnackBar(
                context,
                l10n.get('dash.actionPreview'),
              ),
            ),
            DashboardQuickAction(
              label: l10n.get('dash.master.audit'),
              icon: Icons.policy_outlined,
              onTap: () => showPreviewSnackBar(
                context,
                l10n.get('dash.actionPreview'),
              ),
            ),
            DashboardQuickAction(
              label: l10n.get('dash.master.configuration'),
              icon: Icons.tune_rounded,
              onTap: () => showPreviewSnackBar(
                context,
                l10n.get('dash.actionPreview'),
              ),
            ),
          ],
          activities: <DashboardActivity>[
            DashboardActivity(
              title: l10n.get('dash.master.permissions'),
              subtitle: l10n.get('dash.master.permissionsBody'),
              time: l10n.get('dash.today'),
              icon: Icons.lock_person_outlined,
              tone: DashboardTone.primary,
            ),
            DashboardActivity(
              title: l10n.get('dash.master.securityEvents'),
              subtitle: l10n.get('dash.master.auditBody'),
              time: l10n.get('dash.thisWeek'),
              icon: Icons.security_outlined,
              tone: DashboardTone.warning,
            ),
            DashboardActivity(
              title: l10n.get('dash.master.lastReview'),
              subtitle: l10n.get('dash.master.adminAccountsBody'),
              time: l10n.get('dash.thisMonth'),
              icon: Icons.event_repeat_outlined,
              tone: DashboardTone.success,
            ),
          ],
          chartTitle: l10n.get('dash.master.activityTitle'),
          chartCaption: l10n.get('dash.master.auditNote'),
          chartValues: <double>[4, 6, 3, 7, 5, 8],
          chartLabels: const <String>['Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
          chartTone: DashboardTone.warning,
        ),
      ),
      DashboardModule(
        id: 'admins',
        labelKey: 'dash.master.admins',
        icon: Icons.manage_accounts_outlined,
        builder: (BuildContext context) => _MasterAdminsPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'permissions',
        labelKey: 'dash.master.permissions',
        icon: Icons.lock_person_outlined,
        builder: (BuildContext context) => _MasterPermissionsPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'activity',
        labelKey: 'dash.master.activity',
        icon: Icons.timeline_rounded,
        builder: (BuildContext context) => _MasterActivityPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'configuration',
        labelKey: 'dash.master.configuration',
        icon: Icons.tune_rounded,
        builder: (BuildContext context) => _MasterConfigurationPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'audit',
        labelKey: 'dash.master.audit',
        icon: Icons.policy_outlined,
        builder: (BuildContext context) => _MasterAuditPanel(l10n: l10n),
      ),
    ];

    return DashboardScaffold(role: UserRole.masterAdmin, modules: modules);
  }
}

class _MasterAdminsPanel extends StatelessWidget {
  const _MasterAdminsPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        DemoNotice(message: l10n.get('dash.demoNotice'), dense: true),
        const SizedBox(height: AppSpacing.md),
        DashboardTable(
          columns: <String>[
            l10n.get('dash.table.admin'),
            l10n.get('dash.table.role'),
            l10n.get('dash.table.status'),
            l10n.get('dash.table.actions'),
          ],
          rows: <List<Widget>>[
            <Widget>[
              DashboardTableCell(
                title: 'Demo Admin 01',
                subtitle: 'admin01@example.com',
              ),
              DashboardTableCell(title: l10n.get('role.admin')),
              DashboardStatusPill(
                label: l10n.get('dash.active'),
                tone: AppBadgeTone.success,
              ),
              OutlinedButton(
                onPressed: () => showPreviewSnackBar(
                  context,
                  l10n.get('dash.actionPreview'),
                ),
                child: Text(l10n.get('dash.master.manageAdmin')),
              ),
            ],
            <Widget>[
              DashboardTableCell(
                title: 'Demo Admin 02',
                subtitle: 'admin02@example.com',
              ),
              DashboardTableCell(title: l10n.get('role.admin')),
              DashboardStatusPill(
                label: l10n.get('dash.active'),
                tone: AppBadgeTone.success,
              ),
              OutlinedButton(
                onPressed: () => showPreviewSnackBar(
                  context,
                  l10n.get('dash.actionPreview'),
                ),
                child: Text(l10n.get('dash.master.manageAdmin')),
              ),
            ],
            <Widget>[
              DashboardTableCell(
                title: 'Demo Admin 03',
                subtitle: 'admin03@example.com',
              ),
              DashboardTableCell(title: l10n.get('role.admin')),
              DashboardStatusPill(
                label: l10n.get('dash.inactive'),
                tone: AppBadgeTone.neutral,
              ),
              OutlinedButton(
                onPressed: () => showPreviewSnackBar(
                  context,
                  l10n.get('dash.actionPreview'),
                ),
                child: Text(l10n.get('dash.master.manageAdmin')),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _MasterPermissionsPanel extends StatelessWidget {
  const _MasterPermissionsPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final List<(String, String, AppBadgeTone)> rows =
        <(String, String, AppBadgeTone)>[
      (
        l10n.get('dash.master.permissionUsers'),
        l10n.get('dash.master.fullAccess'),
        AppBadgeTone.success,
      ),
      (
        l10n.get('dash.master.permissionCars'),
        l10n.get('dash.master.fullAccess'),
        AppBadgeTone.success,
      ),
      (
        l10n.get('dash.master.permissionBookings'),
        l10n.get('dash.master.readOnly'),
        AppBadgeTone.info,
      ),
      (
        l10n.get('dash.master.permissionRates'),
        l10n.get('dash.master.readOnly'),
        AppBadgeTone.info,
      ),
      (
        l10n.get('dash.master.permissionAdmins'),
        l10n.get('dash.master.noAccess'),
        AppBadgeTone.neutral,
      ),
      (
        l10n.get('dash.master.permissionAudit'),
        l10n.get('dash.master.fullAccess'),
        AppBadgeTone.success,
      ),
    ];

    return Column(
      children: <Widget>[
        DemoNotice(
          message: l10n.get('dash.master.permissionsBody'),
          dense: true,
        ),
        const SizedBox(height: AppSpacing.md),
        AppCard(
          child: Column(
            children: rows
                .map(
                  ((String, String, AppBadgeTone) row) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            row.$1,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                        AppBadge(
                          label: row.$2,
                          tone: row.$3,
                          dense: true,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        OutlinedButton(
                          onPressed: () => showPreviewSnackBar(
                            context,
                            l10n.get('dash.actionPreview'),
                          ),
                          child: Text(
                            row.$2 == l10n.get('dash.master.noAccess')
                                ? l10n.get('dash.master.grant')
                                : l10n.get('dash.master.revoke'),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(growable: false),
          ),
        ),
      ],
    );
  }
}

class _MasterActivityPanel extends StatelessWidget {
  const _MasterActivityPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return DashboardTable(
      columns: <String>[
        l10n.get('dash.table.event'),
        l10n.get('dash.table.admin'),
        l10n.get('dash.table.date'),
        l10n.get('dash.table.status'),
      ],
      rows: <List<Widget>>[
        <Widget>[
          DashboardTableCell(
            title: l10n.get('dash.master.permissions'),
            subtitle: l10n.get('dash.master.permissionRates'),
          ),
          DashboardTableCell(title: 'Demo Admin 01'),
          DashboardTableCell(title: l10n.get('dash.today')),
          DashboardStatusPill(
            label: l10n.get('dash.completed'),
            tone: AppBadgeTone.success,
          ),
        ],
        <Widget>[
          DashboardTableCell(
            title: l10n.get('dash.admin.cars'),
            subtitle: l10n.get('dash.admin.carManagementTitle'),
          ),
          DashboardTableCell(title: 'Demo Admin 02'),
          DashboardTableCell(title: l10n.get('dash.thisWeek')),
          DashboardStatusPill(
            label: l10n.get('dash.completed'),
            tone: AppBadgeTone.success,
          ),
        ],
        <Widget>[
          DashboardTableCell(
            title: l10n.get('dash.master.audit'),
            subtitle: l10n.get('dash.master.auditBody'),
          ),
          DashboardTableCell(title: 'Demo Admin 01'),
          DashboardTableCell(title: l10n.get('dash.thisMonth')),
          DashboardStatusPill(
            label: l10n.get('dash.pending'),
            tone: AppBadgeTone.warning,
          ),
        ],
      ],
    );
  }
}

class _MasterConfigurationPanel extends StatelessWidget {
  const _MasterConfigurationPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        AppSectionCard(
          title: l10n.get('dash.master.configurationTitle'),
          description: l10n.get('dash.master.configurationBody'),
          child: DashboardSettingsList(
            items: <DashboardSettingItem>[
              DashboardSettingItem(
                label: l10n.get('dash.admin.registration'),
                description: l10n.get('dash.admin.platformSettingsBody'),
                value: true,
                icon: Icons.how_to_reg_outlined,
              ),
              DashboardSettingItem(
                label: l10n.get('dash.admin.maintenance'),
                description: l10n.get('dash.admin.platformSettingsBody'),
                value: false,
                icon: Icons.construction_outlined,
              ),
              DashboardSettingItem(
                label: l10n.get('dash.admin.approval'),
                description: l10n.get('dash.admin.carManagementTitle'),
                value: true,
                icon: Icons.approval_outlined,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Align(
          alignment: Alignment.centerRight,
          child: FilledButton.icon(
            onPressed: () => showPreviewSnackBar(
              context,
              l10n.get('dash.savePreview'),
            ),
            icon: const Icon(Icons.save_outlined, size: 18),
            label: Text(l10n.get('dash.admin.saveSettings')),
          ),
        ),
      ],
    );
  }
}

class _MasterAuditPanel extends StatelessWidget {
  const _MasterAuditPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        DemoNotice(message: l10n.get('dash.master.auditNote'), dense: true),
        const SizedBox(height: AppSpacing.md),
        DashboardTable(
          columns: <String>[
            l10n.get('dash.master.auditEvent'),
            l10n.get('dash.master.auditActor'),
            l10n.get('dash.master.auditTime'),
            l10n.get('dash.table.status'),
          ],
          rows: <List<Widget>>[
            <Widget>[
              DashboardTableCell(
                title: l10n.get('dash.master.permissions'),
                subtitle: l10n.get('dash.master.revoke'),
              ),
              DashboardTableCell(title: 'Demo Admin 01'),
              DashboardTableCell(title: l10n.get('dash.today')),
              DashboardStatusPill(
                label: l10n.get('dash.completed'),
                tone: AppBadgeTone.success,
              ),
            ],
            <Widget>[
              DashboardTableCell(
                title: l10n.get('dash.admin.registration'),
                subtitle: l10n.get('dash.admin.platformSettingsTitle'),
              ),
              DashboardTableCell(title: 'Demo Admin 02'),
              DashboardTableCell(title: l10n.get('dash.thisWeek')),
              DashboardStatusPill(
                label: l10n.get('dash.completed'),
                tone: AppBadgeTone.success,
              ),
            ],
            <Widget>[
              DashboardTableCell(
                title: l10n.get('dash.master.securityEvents'),
                subtitle: l10n.get('dash.master.auditBody'),
              ),
              DashboardTableCell(title: 'Demo Admin 01'),
              DashboardTableCell(title: l10n.get('dash.thisMonth')),
              DashboardStatusPill(
                label: l10n.get('dash.pending'),
                tone: AppBadgeTone.warning,
              ),
            ],
          ],
        ),
      ],
    );
  }
}
