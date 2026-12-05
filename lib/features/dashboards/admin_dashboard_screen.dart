import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/data/demo_data.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_dialog.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/demo_notice.dart';
import '../../models/booking_summary.dart';
import '../../models/car.dart';
import '../../models/car_category.dart';
import '../../models/dashboard_module.dart';
import '../../models/user_role.dart';
import '../../shared/widgets/dashboard/dashboard_table.dart';
import '../../shared/widgets/dashboard/dashboard_widgets.dart';
import '../../shared/widgets/dashboard_scaffold.dart';

/// Admin workspace preview.
class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    final List<DashboardModule> modules = <DashboardModule>[
      DashboardModule(
        id: 'overview',
        labelKey: 'dash.overview',
        icon: Icons.space_dashboard_outlined,
        builder: (BuildContext context) => DashboardOverview(
          role: UserRole.admin,
          stats: <DashboardStat>[
            DashboardStat(
              label: l10n.get('dash.admin.totalUsers'),
              value: '1,284',
              icon: Icons.people_outline_rounded,
              tone: DashboardTone.primary,
            ),
            DashboardStat(
              label: l10n.get('dash.admin.totalCars'),
              value: '326',
              icon: Icons.directions_car_outlined,
              tone: DashboardTone.info,
            ),
            DashboardStat(
              label: l10n.get('dash.admin.totalBookings'),
              value: '2,940',
              icon: Icons.receipt_long_outlined,
              tone: DashboardTone.success,
            ),
            DashboardStat(
              label: l10n.get('dash.admin.pendingApprovals'),
              value: '18',
              icon: Icons.pending_actions_outlined,
              tone: DashboardTone.warning,
            ),
          ],
          quickActions: <DashboardQuickAction>[
            DashboardQuickAction(
              label: l10n.get('dash.admin.users'),
              icon: Icons.people_outline_rounded,
              onTap: () => _preview(context, l10n),
            ),
            DashboardQuickAction(
              label: l10n.get('dash.admin.cars'),
              icon: Icons.directions_car_outlined,
              onTap: () => _preview(context, l10n),
            ),
            DashboardQuickAction(
              label: l10n.get('dash.admin.bookings'),
              icon: Icons.receipt_long_outlined,
              onTap: () => _preview(context, l10n),
            ),
            DashboardQuickAction(
              label: l10n.get('dash.admin.globalRates'),
              icon: Icons.tune_rounded,
              onTap: () => _preview(context, l10n),
            ),
          ],
          activities: <DashboardActivity>[
            DashboardActivity(
              title: l10n.get('dash.admin.pendingApprovals'),
              subtitle: l10n.get('dash.admin.carManagementTitle'),
              time: l10n.get('dash.today'),
              icon: Icons.approval_outlined,
              tone: DashboardTone.warning,
            ),
            DashboardActivity(
              title: l10n.get('dash.admin.activePartners'),
              subtitle: l10n.get('dash.partner.title'),
              time: l10n.get('dash.thisWeek'),
              icon: Icons.handshake_outlined,
              tone: DashboardTone.info,
            ),
            DashboardActivity(
              title: l10n.get('dash.admin.revenue'),
              subtitle: l10n.get('dash.admin.reportsTitle'),
              time: l10n.get('dash.thisMonth'),
              icon: Icons.trending_up_rounded,
              tone: DashboardTone.success,
            ),
          ],
          chartTitle: l10n.get('dash.admin.reportsTitle'),
          chartCaption: l10n.get('dash.admin.reportsBody'),
          chartValues: <double>[120, 168, 154, 201, 188, 232],
          chartLabels: const <String>['Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
          chartTone: DashboardTone.primary,
        ),
      ),
      DashboardModule(
        id: 'users',
        labelKey: 'dash.admin.users',
        icon: Icons.people_outline_rounded,
        builder: (BuildContext context) => _AdminUsersPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'customers',
        labelKey: 'dash.admin.customers',
        icon: Icons.person_search_outlined,
        builder: (BuildContext context) => _AdminCustomersPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'cars',
        labelKey: 'dash.admin.cars',
        icon: Icons.directions_car_outlined,
        builder: (BuildContext context) => _AdminCarsPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'bookings',
        labelKey: 'dash.admin.bookings',
        icon: Icons.receipt_long_outlined,
        builder: (BuildContext context) => _AdminBookingsPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'categories',
        labelKey: 'dash.admin.categories',
        icon: Icons.category_outlined,
        builder: (BuildContext context) => _AdminCategoriesPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'rates',
        labelKey: 'dash.admin.globalRates',
        icon: Icons.tune_rounded,
        builder: (BuildContext context) => _AdminRatesPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'categoryRates',
        labelKey: 'dash.admin.categoryRates',
        icon: Icons.price_change_outlined,
        builder: (BuildContext context) => _AdminCategoryRatesPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'reports',
        labelKey: 'dash.admin.reports',
        icon: Icons.insights_outlined,
        builder: (BuildContext context) => _AdminReportsPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'settings',
        labelKey: 'dash.admin.platformSettings',
        icon: Icons.settings_outlined,
        builder: (BuildContext context) => _AdminSettingsPanel(l10n: l10n),
      ),
    ];

    return DashboardScaffold(role: UserRole.admin, modules: modules);
  }

  static void _preview(BuildContext context, AppLocalizations l10n) {
    showPreviewSnackBar(context, l10n.get('dash.actionPreview'));
  }
}

class _AdminUsersPanel extends StatelessWidget {
  const _AdminUsersPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return DashboardTable(
      columns: <String>[
        l10n.get('dash.table.name'),
        l10n.get('dash.table.role'),
        l10n.get('dash.table.status'),
        l10n.get('dash.table.lastActive'),
      ],
      rows: <List<Widget>>[
        <Widget>[
          DashboardTableCell(
            title: 'Demo User 01',
            subtitle: l10n.get('profile.demoEmail'),
          ),
          DashboardTableCell(title: l10n.get('role.customer')),
          DashboardStatusPill(
            label: l10n.get('dash.active'),
            tone: AppBadgeTone.success,
          ),
          DashboardTableCell(title: l10n.get('dash.today')),
        ],
        <Widget>[
          DashboardTableCell(
            title: 'Demo User 02',
            subtitle: 'owner02@example.com',
          ),
          DashboardTableCell(title: l10n.get('role.carOwner')),
          DashboardStatusPill(
            label: l10n.get('dash.active'),
            tone: AppBadgeTone.success,
          ),
          DashboardTableCell(title: l10n.get('dash.thisWeek')),
        ],
        <Widget>[
          DashboardTableCell(
            title: 'Demo User 03',
            subtitle: 'partner03@example.com',
          ),
          DashboardTableCell(title: l10n.get('role.partner')),
          DashboardStatusPill(
            label: l10n.get('dash.pending'),
            tone: AppBadgeTone.warning,
          ),
          DashboardTableCell(title: l10n.get('dash.thisMonth')),
        ],
        <Widget>[
          DashboardTableCell(
            title: 'Demo User 04',
            subtitle: 'customer04@example.com',
          ),
          DashboardTableCell(title: l10n.get('role.customer')),
          DashboardStatusPill(
            label: l10n.get('dash.inactive'),
            tone: AppBadgeTone.neutral,
          ),
          DashboardTableCell(title: l10n.get('dash.thisMonth')),
        ],
      ],
    );
  }
}

class _AdminCustomersPanel extends StatelessWidget {
  const _AdminCustomersPanel({required this.l10n});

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
            l10n.get('dash.customer.myBookings'),
            l10n.get('dash.table.status'),
            l10n.get('dash.table.actions'),
          ],
          rows: <List<Widget>>[
            <Widget>[
              DashboardTableCell(
                title: 'Demo Customer A',
                subtitle: 'customer.a@example.com',
              ),
              DashboardTableCell(title: '6'),
              DashboardStatusPill(
                label: l10n.get('dash.active'),
                tone: AppBadgeTone.success,
              ),
              OutlinedButton(
                onPressed: () => showPreviewSnackBar(
                  context,
                  l10n.get('dash.actionPreview'),
                ),
                child: Text(l10n.get('common.viewDetails')),
              ),
            ],
            <Widget>[
              DashboardTableCell(
                title: 'Demo Customer B',
                subtitle: 'customer.b@example.com',
              ),
              DashboardTableCell(title: '2'),
              DashboardStatusPill(
                label: l10n.get('dash.active'),
                tone: AppBadgeTone.success,
              ),
              OutlinedButton(
                onPressed: () => showPreviewSnackBar(
                  context,
                  l10n.get('dash.actionPreview'),
                ),
                child: Text(l10n.get('common.viewDetails')),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _AdminCarsPanel extends StatelessWidget {
  const _AdminCarsPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return DashboardTable(
      columns: <String>[
        l10n.get('dash.table.vehicle'),
        l10n.get('dash.owner.category'),
        l10n.get('dash.table.status'),
        l10n.get('dash.table.actions'),
      ],
      rows: DemoData.cars.map((Car car) {
        return <Widget>[
          DashboardTableCell(
            title: l10n.get(car.nameKey),
            subtitle: l10n.get(
              'home.featured.seats',
              params: <String, String>{'count': '${car.seats}'},
            ),
          ),
          DashboardTableCell(
            title: l10n.get('home.categories.${car.categoryId}'),
          ),
          DashboardStatusPill(
            label: l10n.get('dash.approved'),
            tone: AppBadgeTone.success,
          ),
          OutlinedButton(
            onPressed: () => showPreviewSnackBar(
              context,
              l10n.get('dash.actionPreview'),
            ),
            child: Text(l10n.get('common.edit')),
          ),
        ];
      }).toList(growable: false),
    );
  }
}

class _AdminBookingsPanel extends StatelessWidget {
  const _AdminBookingsPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return DashboardTable(
      columns: <String>[
        l10n.get('dash.table.id'),
        l10n.get('dash.table.customer'),
        l10n.get('dash.table.car'),
        l10n.get('dash.table.date'),
        l10n.get('dash.table.status'),
      ],
      rows: DemoData.bookings.map((booking) {
        return <Widget>[
          DashboardTableCell(title: booking.id),
          DashboardTableCell(title: 'Demo Customer A'),
          DashboardTableCell(title: l10n.get(booking.carNameKey)),
          DashboardTableCell(title: booking.dateLabel),
          DashboardStatusPill(
            label: l10n.get(booking.statusKey),
            tone: _statusTone(booking.status),
          ),
        ];
      }).toList(growable: false),
    );
  }

  static AppBadgeTone _statusTone(BookingStatus status) => switch (status) {
        BookingStatus.upcoming => AppBadgeTone.primary,
        BookingStatus.ongoing => AppBadgeTone.warning,
        BookingStatus.completed => AppBadgeTone.success,
        BookingStatus.cancelled => AppBadgeTone.error,
      };
}

class _AdminCategoriesPanel extends StatelessWidget {
  const _AdminCategoriesPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return DashboardTable(
      columns: <String>[
        l10n.get('dash.table.name'),
        l10n.get('dash.admin.baseRate'),
        l10n.get('dash.table.status'),
        l10n.get('dash.table.actions'),
      ],
      rows: DemoData.categories.map((CarCategory category) {
        final List<Car> cars = DemoData.cars
            .where((Car car) => car.categoryId == category.id)
            .toList(growable: false);
        final String rate =
            cars.isEmpty ? '—' : '₹${cars.first.demoPricePerDay}';
        return <Widget>[
          DashboardTableCell(title: l10n.get(category.nameKey)),
          DashboardTableCell(title: rate),
          DashboardStatusPill(
            label: l10n.get('dash.active'),
            tone: AppBadgeTone.success,
          ),
          OutlinedButton(
            onPressed: () => showPreviewSnackBar(
              context,
              l10n.get('dash.actionPreview'),
            ),
            child: Text(l10n.get('common.edit')),
          ),
        ];
      }).toList(growable: false),
    );
  }
}

class _AdminRatesPanel extends StatelessWidget {
  const _AdminRatesPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        DashboardFormCard(
          title: l10n.get('dash.admin.globalRatesTitle'),
          subtitle: l10n.get('dash.admin.globalRatesBody'),
          submitLabel: l10n.get('dash.admin.saveRates'),
          note: l10n.get('dash.admin.rateNote'),
          onSubmit: () => showPreviewSnackBar(
            context,
            l10n.get('dash.savePreview'),
          ),
          fields: <DashboardFormField>[
            DashboardFormField(
              child: AppTextField(
                label: l10n.get('dash.admin.baseRate'),
                prefixIcon: Icons.currency_rupee_rounded,
                keyboardType: TextInputType.number,
                initialValue: '3200',
              ),
            ),
            DashboardFormField(
              child: AppTextField(
                label: l10n.get('dash.admin.perKmRate'),
                prefixIcon: Icons.straighten_rounded,
                keyboardType: TextInputType.number,
                initialValue: '14',
              ),
            ),
            DashboardFormField(
              child: AppTextField(
                label: l10n.get('dash.admin.driverAllowance'),
                prefixIcon: Icons.person_outline_rounded,
                keyboardType: TextInputType.number,
                initialValue: '400',
              ),
            ),
            DashboardFormField(
              child: AppTextField(
                label: l10n.get('dash.admin.nightCharge'),
                prefixIcon: Icons.nightlight_outlined,
                keyboardType: TextInputType.number,
                initialValue: '250',
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        DemoNotice(message: l10n.get('dash.admin.rateNote'), dense: true),
      ],
    );
  }
}

class _AdminCategoryRatesPanel extends StatelessWidget {
  const _AdminCategoryRatesPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        AppSectionCard(
          title: l10n.get('dash.admin.categoryRatesTitle'),
          description: l10n.get('dash.admin.categoryRatesBody'),
          child: Column(
            children: DemoData.categories.map((CarCategory category) {
              final List<Car> cars = DemoData.cars
                  .where((Car car) => car.categoryId == category.id)
                  .toList(growable: false);
              final String rate =
                  cars.isEmpty ? '—' : '₹${cars.first.demoPricePerDay}';
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(
                  radius: 17,
                  backgroundColor:
                      Theme.of(context).colorScheme.primary.withValues(
                            alpha: 0.1,
                          ),
                  child: Icon(
                    category.icon,
                    size: 17,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                title: Text(l10n.get(category.nameKey)),
                trailing: Text(
                  rate,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              );
            }).toList(growable: false),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        DemoNotice(message: l10n.get('dash.admin.rateNote'), dense: true),
      ],
    );
  }
}

class _AdminReportsPanel extends StatelessWidget {
  const _AdminReportsPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        DashboardStatsGrid(
          stats: <DashboardStat>[
            DashboardStat(
              label: l10n.get('dash.admin.totalBookings'),
              value: '2,940',
              icon: Icons.receipt_long_outlined,
              tone: DashboardTone.primary,
            ),
            DashboardStat(
              label: l10n.get('dash.admin.revenue'),
              value: '₹18.6L',
              icon: Icons.currency_rupee_rounded,
              tone: DashboardTone.success,
            ),
            DashboardStat(
              label: l10n.get('dash.admin.activePartners'),
              value: '42',
              icon: Icons.handshake_outlined,
              tone: DashboardTone.info,
            ),
            DashboardStat(
              label: l10n.get('dash.admin.pendingApprovals'),
              value: '18',
              icon: Icons.pending_actions_outlined,
              tone: DashboardTone.warning,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        DashboardBarChart(
          title: l10n.get('dash.admin.reportsTitle'),
          caption: l10n.get('dash.admin.reportsBody'),
          values: <double>[120, 168, 154, 201, 188, 232],
          labels: const <String>['Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: <Widget>[
            Expanded(
              child: AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      l10n.get('dash.admin.period'),
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      l10n.get('dash.thisMonth'),
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            FilledButton.icon(
              onPressed: () => showPreviewSnackBar(
                context,
                l10n.get('dash.exportPreview'),
              ),
              icon: const Icon(Icons.download_outlined, size: 18),
              label: Text(l10n.get('dash.admin.exportReport')),
            ),
          ],
        ),
      ],
    );
  }
}

class _AdminSettingsPanel extends StatelessWidget {
  const _AdminSettingsPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        AppSectionCard(
          title: l10n.get('dash.admin.platformSettingsTitle'),
          description: l10n.get('dash.admin.platformSettingsBody'),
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
