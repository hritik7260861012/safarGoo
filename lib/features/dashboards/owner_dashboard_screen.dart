import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_routes.dart';
import '../../core/data/demo_data.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_date_field.dart';
import '../../core/widgets/app_dialog.dart';
import '../../core/widgets/app_dropdown.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/demo_notice.dart';
import '../../models/car.dart';
import '../../models/dashboard_module.dart';
import '../../models/user_role.dart';
import '../../shared/widgets/dashboard/dashboard_table.dart';
import '../../shared/widgets/dashboard/dashboard_widgets.dart';
import '../../shared/widgets/dashboard_scaffold.dart';

/// Car owner workspace preview.
class OwnerDashboardScreen extends StatelessWidget {
  const OwnerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    final List<DashboardModule> modules = <DashboardModule>[
      DashboardModule(
        id: 'overview',
        labelKey: 'dash.overview',
        icon: Icons.space_dashboard_outlined,
        builder: (BuildContext context) => DashboardOverview(
          role: UserRole.carOwner,
          stats: <DashboardStat>[
            DashboardStat(
              label: l10n.get('dash.owner.totalCars'),
              value: '6',
              icon: Icons.directions_car_outlined,
              tone: DashboardTone.primary,
            ),
            DashboardStat(
              label: l10n.get('dash.owner.activeListings'),
              value: '4',
              icon: Icons.check_circle_outline_rounded,
              tone: DashboardTone.success,
            ),
            DashboardStat(
              label: l10n.get('dash.owner.pendingRequests'),
              value: '3',
              icon: Icons.pending_actions_outlined,
              tone: DashboardTone.warning,
            ),
            DashboardStat(
              label: l10n.get('dash.owner.monthlyEarnings'),
              value: '₹1,24,000',
              icon: Icons.payments_outlined,
              tone: DashboardTone.accent,
            ),
          ],
          quickActions: <DashboardQuickAction>[
            DashboardQuickAction(
              label: l10n.get('dash.owner.addCar'),
              icon: Icons.add_circle_outline_rounded,
              onTap: () => _preview(context, l10n),
            ),
            DashboardQuickAction(
              label: l10n.get('dash.owner.availability'),
              icon: Icons.event_available_outlined,
              onTap: () => _preview(context, l10n),
            ),
            DashboardQuickAction(
              label: l10n.get('dash.owner.bookingRequests'),
              icon: Icons.inbox_outlined,
              onTap: () => _preview(context, l10n),
            ),
            DashboardQuickAction(
              label: l10n.get('dash.owner.earnings'),
              icon: Icons.trending_up_rounded,
              onTap: () => _preview(context, l10n),
            ),
          ],
          activities: <DashboardActivity>[
            DashboardActivity(
              title: l10n.get('dash.owner.requestsTitle'),
              subtitle: l10n.get('dash.owner.pendingRequests'),
              time: l10n.get('dash.today'),
              icon: Icons.inbox_outlined,
              tone: DashboardTone.warning,
            ),
            DashboardActivity(
              title: l10n.get('dash.owner.availability'),
              subtitle: l10n.get('dash.owner.availableFrom'),
              time: l10n.get('dash.thisWeek'),
              icon: Icons.event_available_outlined,
              tone: DashboardTone.primary,
            ),
            DashboardActivity(
              title: l10n.get('dash.owner.earnings'),
              subtitle: l10n.get('dash.owner.earningsThisMonth'),
              time: l10n.get('dash.thisMonth'),
              icon: Icons.payments_outlined,
              tone: DashboardTone.success,
            ),
          ],
          chartTitle: l10n.get('dash.owner.earningsTitle'),
          chartCaption: l10n.get('dash.owner.earningsNote'),
          chartValues: <double>[42, 58, 51, 66, 74, 68],
          chartLabels: const <String>['Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
          chartTone: DashboardTone.accent,
        ),
      ),
      DashboardModule(
        id: 'cars',
        labelKey: 'dash.owner.myCars',
        icon: Icons.directions_car_outlined,
        builder: (BuildContext context) => _OwnerCarsPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'add',
        labelKey: 'dash.owner.addCar',
        icon: Icons.add_circle_outline_rounded,
        builder: (BuildContext context) => _OwnerAddCarPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'availability',
        labelKey: 'dash.owner.availability',
        icon: Icons.event_available_outlined,
        builder: (BuildContext context) => _OwnerAvailabilityPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'requests',
        labelKey: 'dash.owner.bookingRequests',
        icon: Icons.inbox_outlined,
        builder: (BuildContext context) => Column(
          children: <Widget>[
            DemoNotice(message: l10n.get('dash.demoNotice'), dense: true),
            const SizedBox(height: AppSpacing.md),
            DashboardRequestList(
              acceptLabel: l10n.get('dash.owner.accept'),
              declineLabel: l10n.get('dash.owner.decline'),
              items: <DashboardRequestItem>[
                DashboardRequestItem(
                  id: 'REQ-2041',
                  customer: 'Demo Customer A',
                  vehicle: l10n.get('demo.car.signaturePremium'),
                  route:
                      '${l10n.get('home.destinations.jaipur')} → ${l10n.get('home.destinations.udaipur')}',
                  date: '12 Dec 2026',
                ),
                DashboardRequestItem(
                  id: 'REQ-2038',
                  customer: 'Demo Customer B',
                  vehicle: l10n.get('demo.car.trailSuv'),
                  route:
                      '${l10n.get('home.destinations.delhi')} → ${l10n.get('home.destinations.agra')}',
                  date: '18 Dec 2026',
                  tone: DashboardTone.info,
                ),
                DashboardRequestItem(
                  id: 'REQ-2031',
                  customer: 'Demo Customer C',
                  vehicle: l10n.get('demo.car.citySedan'),
                  route:
                      '${l10n.get('home.destinations.mumbai')} → ${l10n.get('home.destinations.goa')}',
                  date: '22 Dec 2026',
                  tone: DashboardTone.primary,
                ),
              ],
            ),
          ],
        ),
      ),
      DashboardModule(
        id: 'earnings',
        labelKey: 'dash.owner.earnings',
        icon: Icons.payments_outlined,
        builder: (BuildContext context) => _OwnerEarningsPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'profile',
        labelKey: 'dash.owner.profile',
        icon: Icons.storefront_outlined,
        builder: (BuildContext context) => DashboardLinkList(
          items: <DashboardLinkItem>[
            DashboardLinkItem(
              label: l10n.get('dash.owner.profileTitle'),
              description: l10n.get('dash.owner.profileBody'),
              icon: Icons.storefront_outlined,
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

    return DashboardScaffold(role: UserRole.carOwner, modules: modules);
  }

  static void _preview(BuildContext context, AppLocalizations l10n) {
    showPreviewSnackBar(context, l10n.get('dash.actionPreview'));
  }
}

class _OwnerCarsPanel extends StatelessWidget {
  const _OwnerCarsPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return DashboardTable(
      columns: <String>[
        l10n.get('dash.table.vehicle'),
        l10n.get('dash.table.owner'),
        l10n.get('dash.table.status'),
        l10n.get('dash.table.actions'),
      ],
      rows: DemoData.cars.take(6).map((Car car) {
        final bool active = car.seats >= 5;
        return <Widget>[
          DashboardTableCell(
            title: l10n.get(car.nameKey),
            subtitle: l10n.get('home.categories.${car.categoryId}'),
          ),
          DashboardTableCell(
            title: l10n.get('cars.details.ownerName'),
            subtitle: l10n.get(
              'home.featured.seats',
              params: <String, String>{'count': '${car.seats}'},
            ),
          ),
          DashboardStatusPill(
            label: active
                ? l10n.get('dash.active')
                : l10n.get('dash.inactive'),
            tone: active ? AppBadgeTone.success : AppBadgeTone.neutral,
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

class _OwnerAddCarPanel extends StatelessWidget {
  const _OwnerAddCarPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        DashboardFormCard(
          title: l10n.get('dash.owner.addCarTitle'),
          subtitle: l10n.get('dash.owner.addCarBody'),
          submitLabel: l10n.get('dash.owner.saveCar'),
          onSubmit: () => showPreviewSnackBar(
            context,
            l10n.get('dash.savePreview'),
          ),
          fields: <DashboardFormField>[
            DashboardFormField(
              child: AppTextField(
                label: l10n.get('dash.owner.carName'),
                prefixIcon: Icons.directions_car_outlined,
              ),
            ),
            DashboardFormField(
              child: AppTextField(
                label: l10n.get('dash.owner.brand'),
                prefixIcon: Icons.sell_outlined,
              ),
            ),
            DashboardFormField(
              child: AppTextField(
                label: l10n.get('dash.owner.model'),
                prefixIcon: Icons.model_training_outlined,
              ),
            ),
            DashboardFormField(
              child: AppTextField(
                label: l10n.get('dash.owner.year'),
                prefixIcon: Icons.calendar_today_outlined,
                keyboardType: TextInputType.number,
              ),
            ),
            DashboardFormField(
              child: AppDropdownField<String>(
                label: l10n.get('dash.owner.category'),
                prefixIcon: Icons.category_outlined,
                initialValue: 'hatchback',
                options: DemoData.categories
                    .map(
                      (category) => AppDropdownOption<String>(
                        value: category.id,
                        label: l10n.get(category.nameKey),
                      ),
                    )
                    .toList(growable: false),
                onChanged: (_) {},
              ),
            ),
            DashboardFormField(
              child: AppTextField(
                label: l10n.get('dash.owner.seats'),
                prefixIcon: Icons.airline_seat_recline_normal_rounded,
                keyboardType: TextInputType.number,
              ),
            ),
            DashboardFormField(
              child: AppDropdownField<String>(
                label: l10n.get('dash.owner.fuel'),
                prefixIcon: Icons.local_gas_station_outlined,
                initialValue: 'petrol',
                options: <AppDropdownOption<String>>[
                  AppDropdownOption<String>(
                    value: 'petrol',
                    label: l10n.get('home.featured.petrol'),
                  ),
                  AppDropdownOption<String>(
                    value: 'diesel',
                    label: l10n.get('home.featured.diesel'),
                  ),
                  AppDropdownOption<String>(
                    value: 'electric',
                    label: l10n.get('home.featured.electric'),
                  ),
                  AppDropdownOption<String>(
                    value: 'cng',
                    label: l10n.get('home.featured.cng'),
                  ),
                ],
                onChanged: (_) {},
              ),
            ),
            DashboardFormField(
              child: AppDropdownField<String>(
                label: l10n.get('dash.owner.transmission'),
                prefixIcon: Icons.settings_input_component_outlined,
                initialValue: 'manual',
                options: <AppDropdownOption<String>>[
                  AppDropdownOption<String>(
                    value: 'manual',
                    label: l10n.get('home.featured.manual'),
                  ),
                  AppDropdownOption<String>(
                    value: 'automatic',
                    label: l10n.get('home.featured.automatic'),
                  ),
                ],
                onChanged: (_) {},
              ),
            ),
            DashboardFormField(
              child: AppTextField(
                label: l10n.get('dash.owner.registration'),
                prefixIcon: Icons.pin_outlined,
              ),
            ),
            DashboardFormField(
              fullWidth: true,
              child: AppTextField(
                label: l10n.get('dash.owner.description'),
                prefixIcon: Icons.notes_outlined,
                maxLines: 3,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        DashboardImageUpload(
          title: l10n.get('dash.owner.carImages'),
          description: l10n.get('dash.owner.uploadNote'),
          buttonLabel: l10n.get('dash.owner.uploadImages'),
          note: l10n.get('dash.owner.uploadNote'),
          onPressed: () => showPreviewSnackBar(
            context,
            l10n.get('dash.actionPreview'),
          ),
        ),
      ],
    );
  }
}

class _OwnerAvailabilityPanel extends StatefulWidget {
  const _OwnerAvailabilityPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  State<_OwnerAvailabilityPanel> createState() => _OwnerAvailabilityPanelState();
}

class _OwnerAvailabilityPanelState extends State<_OwnerAvailabilityPanel> {
  DateTime? _from;
  DateTime? _to;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            widget.l10n.get('dash.owner.availabilityTitle'),
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.lg),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final Widget from = AppDateField(
                label: widget.l10n.get('dash.owner.availableFrom'),
                hint: widget.l10n.get('home.search.selectDate'),
                prefixIcon: Icons.event_outlined,
                initialValue: _from,
                onChanged: (DateTime value) => setState(() => _from = value),
              );
              final Widget to = AppDateField(
                label: widget.l10n.get('dash.owner.availableTo'),
                hint: widget.l10n.get('home.search.selectDate'),
                prefixIcon: Icons.event_available_outlined,
                initialValue: _to,
                onChanged: (DateTime value) => setState(() => _to = value),
              );
              if (constraints.maxWidth < 560) {
                return Column(
                  children: <Widget>[
                    from,
                    const SizedBox(height: AppSpacing.md),
                    to,
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(child: from),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(child: to),
                ],
              );
            },
          ),
          const SizedBox(height: AppSpacing.md),
          Align(
            alignment: Alignment.centerRight,
            child: AppButton(
              label: widget.l10n.get('dash.owner.saveAvailability'),
              icon: Icons.save_outlined,
              onPressed: () => showPreviewSnackBar(
                context,
                widget.l10n.get('dash.savePreview'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OwnerEarningsPanel extends StatelessWidget {
  const _OwnerEarningsPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        DashboardStatsGrid(
          stats: <DashboardStat>[
            DashboardStat(
              label: l10n.get('dash.owner.earningsThisMonth'),
              value: '₹1,24,000',
              icon: Icons.payments_outlined,
              tone: DashboardTone.success,
            ),
            DashboardStat(
              label: l10n.get('dash.owner.earningsLastMonth'),
              value: '₹98,500',
              icon: Icons.history_rounded,
              tone: DashboardTone.primary,
            ),
            DashboardStat(
              label: l10n.get('dash.owner.earningsAvg'),
              value: '₹6,200',
              icon: Icons.calculate_outlined,
              tone: DashboardTone.info,
            ),
            DashboardStat(
              label: l10n.get('dash.owner.earningsPayouts'),
              value: '₹42,000',
              icon: Icons.account_balance_wallet_outlined,
              tone: DashboardTone.accent,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        DemoNotice(
          message: l10n.get('dash.owner.earningsNote'),
          dense: true,
        ),
        const SizedBox(height: AppSpacing.md),
        DashboardBarChart(
          title: l10n.get('dash.owner.earningsTitle'),
          caption: l10n.get('dash.owner.earningsNote'),
          values: <double>[42, 58, 51, 66, 74, 68],
          labels: const <String>['Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
          tone: DashboardTone.accent,
        ),
        const SizedBox(height: AppSpacing.md),
        AppCard(
          child: Row(
            children: <Widget>[
              const Icon(
                Icons.info_outline_rounded,
                size: 18,
                color: AppColors.info,
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  l10n.get('dash.owner.earningsNote'),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
