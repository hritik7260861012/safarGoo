import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_routes.dart';
import '../../core/data/demo_data.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_empty_state.dart';
import '../../core/widgets/app_page_header.dart';
import '../../core/widgets/demo_notice.dart';
import '../../core/widgets/responsive_container.dart';
import '../../models/booking_summary.dart';

/// Demonstration booking history with local status filtering.
class BookingHistoryScreen extends StatefulWidget {
  const BookingHistoryScreen({super.key});

  @override
  State<BookingHistoryScreen> createState() => _BookingHistoryScreenState();
}

class _BookingHistoryScreenState extends State<BookingHistoryScreen> {
  String _filter = 'all';

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    final List<DemoBooking> bookings = _filter == 'all'
        ? DemoData.bookings
        : DemoData.bookings
            .where((DemoBooking b) => b.status.name == _filter)
            .toList(growable: false);

    final List<(String, String)> filters = <(String, String)>[
      ('all', l10n.get('common.all')),
      ('upcoming', l10n.get('dash.upcoming')),
      ('ongoing', l10n.get('dash.ongoing')),
      ('completed', l10n.get('dash.completed')),
      ('cancelled', l10n.get('dash.cancelled')),
    ];

    return ResponsiveContainer(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          AppPageHeader(
            eyebrow: l10n.get('common.bookings'),
            title: l10n.get('dash.customer.bookingHistory'),
            subtitle: l10n.get('common.previewNotice'),
            actions: <Widget>[
              AppButton(
                label: l10n.get('dash.customer.explore'),
                icon: Icons.directions_car_outlined,
                onPressed: () => context.go(AppRoutes.cars),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          DemoNotice(message: l10n.get('dash.demoNotice'), dense: true),
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: filters
                .map(
                  ((String, String) filter) => ChoiceChip(
                    label: Text(filter.$2),
                    selected: _filter == filter.$1,
                    onSelected: (_) => setState(() => _filter = filter.$1),
                  ),
                )
                .toList(growable: false),
          ),
          const SizedBox(height: AppSpacing.lg),
          if (bookings.isEmpty)
            AppEmptyState(
              icon: Icons.receipt_long_outlined,
              title: l10n.get('dash.customer.noBookings.title'),
              message: l10n.get('dash.customer.noBookings.body'),
              action: AppButton(
                label: l10n.get('dash.customer.explore'),
                icon: Icons.directions_car_outlined,
                onPressed: () => context.go(AppRoutes.cars),
              ),
            )
          else
            Column(
              children: bookings
                  .map(
                    (DemoBooking booking) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: AppCard(
                        child: LayoutBuilder(
                          builder: (
                            BuildContext context,
                            BoxConstraints constraints,
                          ) {
                            final Widget info = Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Row(
                                  children: <Widget>[
                                    Text(
                                      booking.id,
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
                                        color: theme
                                            .colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                    const SizedBox(width: AppSpacing.xs),
                                    AppBadge(
                                      label: l10n.get(booking.statusKey),
                                      tone: _statusTone(booking.status),
                                      dense: true,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                Text(
                                  '${l10n.get(booking.pickupKey)} → '
                                  '${l10n.get(booking.dropKey)}',
                                  style: theme.textTheme.titleSmall,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${l10n.get(booking.carNameKey)} · '
                                  '${booking.dateLabel}',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            );
                            final Widget actions = Wrap(
                              spacing: AppSpacing.xs,
                              runSpacing: AppSpacing.xs,
                              children: <Widget>[
                                AppButton(
                                  label: l10n.get('common.viewDetails'),
                                  icon: Icons.arrow_forward_rounded,
                                  variant: AppButtonVariant.outline,
                                  onPressed: () =>
                                      context.go(AppRoutes.cars),
                                ),
                              ],
                            );
                            if (constraints.maxWidth < 620) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  info,
                                  const SizedBox(height: AppSpacing.md),
                                  actions,
                                ],
                              );
                            }
                            return Row(
                              children: <Widget>[
                                Expanded(child: info),
                                const SizedBox(width: AppSpacing.md),
                                actions,
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  )
                  .toList(growable: false),
            ),
          const SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }

  static AppBadgeTone _statusTone(BookingStatus status) => switch (status) {
        BookingStatus.upcoming => AppBadgeTone.primary,
        BookingStatus.ongoing => AppBadgeTone.warning,
        BookingStatus.completed => AppBadgeTone.success,
        BookingStatus.cancelled => AppBadgeTone.error,
      };
}
