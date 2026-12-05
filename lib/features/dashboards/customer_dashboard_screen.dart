import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_routes.dart';
import '../../core/data/demo_data.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../models/booking_summary.dart';
import '../../models/dashboard_module.dart';
import '../../models/user_role.dart';
import '../../shared/widgets/dashboard/dashboard_booking_list.dart';
import '../../shared/widgets/dashboard/dashboard_widgets.dart';
import '../../shared/widgets/dashboard_scaffold.dart';

/// Customer workspace preview.
class CustomerDashboardScreen extends StatelessWidget {
  const CustomerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    final List<DashboardModule> modules = <DashboardModule>[
      DashboardModule(
        id: 'overview',
        labelKey: 'dash.overview',
        icon: Icons.space_dashboard_outlined,
        builder: (BuildContext context) => DashboardOverview(
          role: UserRole.customer,
          stats: <DashboardStat>[
            DashboardStat(
              label: l10n.get('dash.customer.activeBookings'),
              value: '2',
              icon: Icons.event_available_outlined,
              tone: DashboardTone.primary,
            ),
            DashboardStat(
              label: l10n.get('dash.customer.upcomingTrips'),
              value: '1',
              icon: Icons.flight_takeoff_rounded,
              tone: DashboardTone.info,
            ),
            DashboardStat(
              label: l10n.get('dash.customer.completedTrips'),
              value: '8',
              icon: Icons.check_circle_outline_rounded,
              tone: DashboardTone.success,
            ),
            DashboardStat(
              label: l10n.get('dash.customer.savedCars'),
              value: '4',
              icon: Icons.favorite_border_rounded,
              tone: DashboardTone.accent,
            ),
          ],
          quickActions: <DashboardQuickAction>[
            DashboardQuickAction(
              label: l10n.get('dash.customer.searchCars'),
              icon: Icons.search_rounded,
              onTap: () => context.go(AppRoutes.cars),
            ),
            DashboardQuickAction(
              label: l10n.get('dash.customer.profile'),
              icon: Icons.person_outline_rounded,
              onTap: () => context.go(AppRoutes.profile),
            ),
            DashboardQuickAction(
              label: l10n.get('dash.customer.notifications'),
              icon: Icons.notifications_none_rounded,
              onTap: () => context.go(AppRoutes.notifications),
            ),
            DashboardQuickAction(
              label: l10n.get('dash.customer.support'),
              icon: Icons.support_agent_rounded,
              onTap: () => context.go(AppRoutes.support),
            ),
          ],
          activities: _activities(l10n),
          chartTitle: l10n.get('dash.customer.recentBookings'),
          chartCaption: l10n.get('dash.demoNotice'),
          chartValues: <double>[2, 3, 5, 4, 6, 3],
          chartLabels: const <String>['Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
        ),
      ),
      DashboardModule(
        id: 'bookings',
        labelKey: 'dash.customer.myBookings',
        icon: Icons.receipt_long_outlined,
        builder: (BuildContext context) => DashboardBookingList(
          bookings: DemoData.bookings,
          showActions: true,
        ),
      ),
      DashboardModule(
        id: 'history',
        labelKey: 'dash.customer.bookingHistory',
        icon: Icons.history_rounded,
        builder: (BuildContext context) => DashboardBookingList(
          bookings: DemoData.bookings
              .where((DemoBooking b) => b.status != BookingStatus.upcoming)
              .toList(growable: false),
          showActions: true,
        ),
      ),
      DashboardModule(
        id: 'search',
        labelKey: 'dash.customer.quickSearch',
        icon: Icons.edit_road_outlined,
        builder: (BuildContext context) => _CustomerSearchPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'profile',
        labelKey: 'dash.customer.profile',
        icon: Icons.person_outline_rounded,
        builder: (BuildContext context) => DashboardLinkList(
          items: <DashboardLinkItem>[
            DashboardLinkItem(
              label: l10n.get('common.editProfile'),
              icon: Icons.edit_outlined,
              onTap: () => context.go(AppRoutes.profile),
            ),
            DashboardLinkItem(
              label: l10n.get('common.notifications'),
              icon: Icons.notifications_none_rounded,
              onTap: () => context.go(AppRoutes.notifications),
            ),
            DashboardLinkItem(
              label: l10n.get('common.settings'),
              icon: Icons.settings_outlined,
              onTap: () => context.go(AppRoutes.settings),
            ),
          ],
        ),
      ),
      DashboardModule(
        id: 'notifications',
        labelKey: 'dash.customer.notifications',
        icon: Icons.notifications_none_rounded,
        builder: (BuildContext context) => _CustomerNotificationPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'support',
        labelKey: 'dash.customer.support',
        icon: Icons.support_agent_rounded,
        builder: (BuildContext context) => _CustomerSupportPanel(l10n: l10n),
      ),
      DashboardModule(
        id: 'settings',
        labelKey: 'dash.customer.settings',
        icon: Icons.settings_outlined,
        builder: (BuildContext context) => DashboardLinkList(
          items: <DashboardLinkItem>[
            DashboardLinkItem(
              label: l10n.get('settings.language'),
              description: l10n.get('settings.languageDesc'),
              icon: Icons.language_rounded,
              onTap: () => context.go(AppRoutes.settings),
            ),
            DashboardLinkItem(
              label: l10n.get('settings.theme'),
              description: l10n.get('settings.themeDesc'),
              icon: Icons.dark_mode_outlined,
              onTap: () => context.go(AppRoutes.settings),
            ),
            DashboardLinkItem(
              label: l10n.get('settings.notifications'),
              description: l10n.get('settings.notificationsDesc'),
              icon: Icons.notifications_active_outlined,
              onTap: () => context.go(AppRoutes.settings),
            ),
          ],
        ),
      ),
    ];

    return DashboardScaffold(role: UserRole.customer, modules: modules);
  }

  static List<DashboardActivity> _activities(AppLocalizations l10n) {
    return <DashboardActivity>[
      DashboardActivity(
        title: l10n.get('dash.customer.nextTrip'),
        subtitle: l10n.get('dash.customer.nextTripBody'),
        time: l10n.get('dash.thisWeek'),
        icon: Icons.flight_takeoff_rounded,
        tone: DashboardTone.primary,
      ),
      DashboardActivity(
        title: l10n.get('notifications.item1.title'),
        subtitle: l10n.get('notifications.item1.time'),
        time: l10n.get('dash.today'),
        icon: Icons.event_available_outlined,
        tone: DashboardTone.success,
      ),
      DashboardActivity(
        title: l10n.get('dash.customer.profileCompletion'),
        subtitle: l10n.get('dash.customer.profileCompletionBody'),
        time: l10n.get('dash.thisMonth'),
        icon: Icons.person_outline_rounded,
        tone: DashboardTone.warning,
      ),
    ];
  }
}

class _CustomerSearchPanel extends StatelessWidget {
  const _CustomerSearchPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            l10n.get('dash.customer.quickSearch'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            l10n.get('dash.customer.quickSearchBody'),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: <Widget>[
              AppButton(
                label: l10n.get('home.search.button'),
                icon: Icons.search_rounded,
                onPressed: () => context.go(AppRoutes.cars),
              ),
              AppButton(
                label: l10n.get('dash.customer.bookingHistory'),
                icon: Icons.history_rounded,
                variant: AppButtonVariant.outline,
                onPressed: () => context.go(AppRoutes.bookingHistory),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CustomerNotificationPanel extends StatelessWidget {
  const _CustomerNotificationPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return DashboardLinkList(
      items: <DashboardLinkItem>[
        for (final String key in <String>[
          'notifications.item1.title',
          'notifications.item2.title',
          'notifications.item3.title',
          'notifications.item4.title',
        ])
          DashboardLinkItem(
            label: l10n.get(key),
            icon: Icons.notifications_none_rounded,
            onTap: () => context.go(AppRoutes.notifications),
          ),
      ],
    );
  }
}

class _CustomerSupportPanel extends StatelessWidget {
  const _CustomerSupportPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        DashboardLinkList(
          items: <DashboardLinkItem>[
            DashboardLinkItem(
              label: l10n.get('home.support.helpCenter'),
              description: l10n.get('home.support.helpCenterBody'),
              icon: Icons.menu_book_outlined,
              onTap: () => context.go(AppRoutes.support),
            ),
            DashboardLinkItem(
              label: l10n.get('home.support.contact'),
              description: l10n.get('home.support.contactBody'),
              icon: Icons.support_agent_rounded,
              onTap: () => context.go(AppRoutes.support),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        SizedBox(
          width: double.infinity,
          child: AppButton(
            label: l10n.get('home.support.visit'),
            icon: Icons.arrow_forward_rounded,
            onPressed: () => context.go(AppRoutes.support),
          ),
        ),
      ],
    );
  }
}
