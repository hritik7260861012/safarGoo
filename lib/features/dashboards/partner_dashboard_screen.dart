import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_routes.dart';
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

/// Partner workspace preview.
class PartnerDashboardScreen extends StatelessWidget {
  const PartnerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    final List<DashboardModule> modules = <DashboardModule>[
      DashboardModule(
        id: 'overview',
        labelKey: 'dash.overview',
        icon: Icons.space_dashboard_outlined,
        builder: (BuildContext context) => DashboardOverview(
          role: UserRole.partner,
          stats: <DashboardStat>[
            DashboardStat(
              label: l10n.get('dash.partner.tasksAssigned'),
              value: '12',
              icon: Icons.assignment_outlined,
              tone: DashboardTone.primary,
            ),
            DashboardStat(
              label: l10n.get('dash.partner.tasksCompleted'),
              value: '9',
              icon: Icons.check_circle_outline_rounded,
              tone: DashboardTone.success,
            ),
            DashboardStat(
              label: l10n.get('dash.partner.pendingTasks'),
              value: '3',
              icon: Icons.pending_actions_outlined,
              tone: DashboardTone.warning,
            ),
            DashboardStat(
              label: l10n.get('dash.partner.avgResponse'),
              value: '14 min',
              icon: Icons.timer_outlined,
              tone: DashboardTone.info,
            ),
          ],
          quickActions: <DashboardQuickAction>[
            DashboardQuickAction(
              label: l10n.get('dash.partner.assignedTasks'),
              icon: Icons.assignment_outlined,
              onTap: () => showPreviewSnackBar(
                context,
                l10n.get('dash.actionPreview'),
              ),
            ),
            DashboardQuickAction(
              label: l10n.get('dash.partner.bookingAssistance'),
              icon: Icons.support_agent_rounded,
              onTap: () => showPreviewSnackBar(
                context,
                l10n.get('dash.actionPreview'),
              ),
            ),
            DashboardQuickAction(
              label: l10n.get('dash.partner.customerAssistance'),
              icon: Icons.headset_mic_outlined,
              onTap: () => showPreviewSnackBar(
                context,
                l10n.get('dash.actionPreview'),
              ),
            ),
          ],
          activities: <DashboardActivity>[
            DashboardActivity(
              title: l10n.get('dash.partner.taskTitle'),
              subtitle: l10n.get('dash.partner.bookingAssistance'),
              time: l10n.get('dash.today'),
              icon: Icons.assignment_turned_in_outlined,
              tone: DashboardTone.primary,
            ),
            DashboardActivity(
              title: l10n.get('dash.partner.customerAssistance'),
              subtitle: l10n.get('dash.partner.customerBody'),
              time: l10n.get('dash.thisWeek'),
              icon: Icons.headset_mic_outlined,
              tone: DashboardTone.info,
            ),
            DashboardActivity(
              title: l10n.get('dash.partner.activity'),
              subtitle: l10n.get('dash.demoNotice'),
              time: l10n.get('dash.thisMonth'),
              icon: Icons.timeline_rounded,
              tone: DashboardTone.success,
            ),
          ],
          chartTitle: l10n.get('dash.partner.bookingOverview'),
          chartCaption: l10n.get('dash.demoNotice'),
          chartValues: <double>[5, 7, 6, 9, 8, 10],
          chartLabels: const <String>['Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
          chartTone: DashboardTone.info,
        ),
      ),
      DashboardModule(
        id: 'tasks',
        labelKey: 'dash.partner.assignedTasks',
        icon: Icons.assignment_outlined,
        builder: (BuildContext context) => _PartnerTasksPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'assist',
        labelKey: 'dash.partner.bookingAssistance',
        icon: Icons.support_agent_rounded,
        builder: (BuildContext context) => DashboardRequestList(
          acceptLabel: l10n.get('dash.partner.acceptTask'),
          declineLabel: l10n.get('dash.owner.decline'),
          items: <DashboardRequestItem>[
            DashboardRequestItem(
              id: 'TASK-118',
              customer: 'Demo Customer A',
              vehicle: l10n.get('demo.car.citySedan'),
              route: l10n.get('dash.partner.assistBody'),
              date: '10 Dec 2026',
            ),
            DashboardRequestItem(
              id: 'TASK-121',
              customer: 'Demo Customer B',
              vehicle: l10n.get('demo.car.trailSuv'),
              route: l10n.get('dash.partner.assistBody'),
              date: '14 Dec 2026',
              tone: DashboardTone.info,
            ),
          ],
        ),
      ),
      DashboardModule(
        id: 'customers',
        labelKey: 'dash.partner.customerAssistance',
        icon: Icons.headset_mic_outlined,
        builder: (BuildContext context) => _PartnerCustomerPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'bookings',
        labelKey: 'dash.partner.bookingOverview',
        icon: Icons.receipt_long_outlined,
        builder: (BuildContext context) => _PartnerBookingsPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'activity',
        labelKey: 'dash.partner.activity',
        icon: Icons.timeline_rounded,
        builder: (BuildContext context) => DashboardLinkList(
          items: <DashboardLinkItem>[
            DashboardLinkItem(
              label: l10n.get('dash.partner.activityTitle'),
              description: l10n.get('dash.demoNotice'),
              icon: Icons.timeline_rounded,
              onTap: () => showPreviewSnackBar(
                context,
                l10n.get('dash.actionPreview'),
              ),
            ),
            DashboardLinkItem(
              label: l10n.get('common.notifications'),
              icon: Icons.notifications_none_rounded,
              onTap: () => context.go(AppRoutes.notifications),
            ),
          ],
        ),
      ),
      DashboardModule(
        id: 'profile',
        labelKey: 'dash.partner.profile',
        icon: Icons.badge_outlined,
        builder: (BuildContext context) => DashboardLinkList(
          items: <DashboardLinkItem>[
            DashboardLinkItem(
              label: l10n.get('dash.partner.profileTitle'),
              description: l10n.get('dash.partner.profileBody'),
              icon: Icons.badge_outlined,
              onTap: () => context.go(AppRoutes.profile),
            ),
            DashboardLinkItem(
              label: l10n.get('common.settings'),
              icon: Icons.settings_outlined,
              onTap: () => context.go(AppRoutes.settings),
            ),
          ],
        ),
      ),
    ];

    return DashboardScaffold(role: UserRole.partner, modules: modules);
  }
}

class _PartnerTasksPanel extends StatelessWidget {
  const _PartnerTasksPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return DashboardTable(
      columns: <String>[
        l10n.get('dash.table.task'),
        l10n.get('dash.table.customer'),
        l10n.get('dash.table.date'),
        l10n.get('dash.table.status'),
      ],
      rows: <List<Widget>>[
        <Widget>[
          DashboardTableCell(
            title: 'TASK-118',
            subtitle: l10n.get('dash.partner.bookingAssistance'),
          ),
          DashboardTableCell(title: 'Demo Customer A'),
          DashboardTableCell(title: '10 Dec 2026'),
          DashboardStatusPill(
            label: l10n.get('dash.pending'),
            tone: AppBadgeTone.warning,
          ),
        ],
        <Widget>[
          DashboardTableCell(
            title: 'TASK-121',
            subtitle: l10n.get('dash.partner.customerAssistance'),
          ),
          DashboardTableCell(title: 'Demo Customer B'),
          DashboardTableCell(title: '14 Dec 2026'),
          DashboardStatusPill(
            label: l10n.get('dash.pending'),
            tone: AppBadgeTone.warning,
          ),
        ],
        <Widget>[
          DashboardTableCell(
            title: 'TASK-109',
            subtitle: l10n.get('dash.partner.bookingAssistance'),
          ),
          DashboardTableCell(title: 'Demo Customer C'),
          DashboardTableCell(title: '02 Dec 2026'),
          DashboardStatusPill(
            label: l10n.get('dash.completed'),
            tone: AppBadgeTone.success,
          ),
        ],
        <Widget>[
          DashboardTableCell(
            title: 'TASK-104',
            subtitle: l10n.get('dash.partner.customerAssistance'),
          ),
          DashboardTableCell(title: 'Demo Customer D'),
          DashboardTableCell(title: '28 Nov 2026'),
          DashboardStatusPill(
            label: l10n.get('dash.completed'),
            tone: AppBadgeTone.success,
          ),
        ],
      ],
    );
  }
}

class _PartnerCustomerPanel extends StatelessWidget {
  const _PartnerCustomerPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        DemoNotice(message: l10n.get('dash.demoNotice'), dense: true),
        const SizedBox(height: AppSpacing.md),
        DashboardTable(
          columns: <String>[
            l10n.get('dash.table.customer'),
            l10n.get('dash.table.task'),
            l10n.get('dash.table.status'),
            l10n.get('dash.table.actions'),
          ],
          rows: <List<Widget>>[
            <Widget>[
              DashboardTableCell(
                title: 'Demo Customer A',
                subtitle: l10n.get('home.destinations.jaipur'),
              ),
              DashboardTableCell(
                title: l10n.get('dash.partner.customerAssistance'),
                subtitle: l10n.get('notifications.item1.time'),
              ),
              DashboardStatusPill(
                label: l10n.get('dash.active'),
                tone: AppBadgeTone.success,
              ),
              OutlinedButton(
                onPressed: () => showPreviewSnackBar(
                  context,
                  l10n.get('dash.actionPreview'),
                ),
                child: Text(l10n.get('dash.partner.acceptTask')),
              ),
            ],
            <Widget>[
              DashboardTableCell(
                title: 'Demo Customer B',
                subtitle: l10n.get('home.destinations.udaipur'),
              ),
              DashboardTableCell(
                title: l10n.get('dash.partner.customerAssistance'),
                subtitle: l10n.get('notifications.item2.time'),
              ),
              DashboardStatusPill(
                label: l10n.get('dash.pending'),
                tone: AppBadgeTone.warning,
              ),
              OutlinedButton(
                onPressed: () => showPreviewSnackBar(
                  context,
                  l10n.get('dash.actionPreview'),
                ),
                child: Text(l10n.get('dash.partner.acceptTask')),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _PartnerBookingsPanel extends StatelessWidget {
  const _PartnerBookingsPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            l10n.get('dash.partner.bookingOverview'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            l10n.get('dash.demoNotice'),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: AppSpacing.md),
          DashboardStatsGrid(
            stats: <DashboardStat>[
              DashboardStat(
                label: l10n.get('dash.ongoing'),
                value: '4',
                icon: Icons.play_circle_outline_rounded,
                tone: DashboardTone.warning,
              ),
              DashboardStat(
                label: l10n.get('dash.completed'),
                value: '26',
                icon: Icons.check_circle_outline_rounded,
                tone: DashboardTone.success,
              ),
              DashboardStat(
                label: l10n.get('dash.upcoming'),
                value: '7',
                icon: Icons.event_available_outlined,
                tone: DashboardTone.primary,
              ),
              DashboardStat(
                label: l10n.get('dash.cancelled'),
                value: '2',
                icon: Icons.cancel_outlined,
                tone: DashboardTone.error,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
