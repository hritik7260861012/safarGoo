import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/widgets/app_badge.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../models/booking_summary.dart';

/// A compact booking list used by customer and owner dashboards.
class DashboardBookingList extends StatelessWidget {
  const DashboardBookingList({
    super.key,
    required this.bookings,
    this.showActions = false,
  });

  final List<DemoBooking> bookings;
  final bool showActions;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    if (bookings.isEmpty) {
      return AppEmptyState(
        icon: Icons.receipt_long_outlined,
        title: l10n.get('dash.customer.noBookings.title'),
        message: l10n.get('dash.customer.noBookings.body'),
      );
    }

    return Column(
      children: bookings
          .map(
            (DemoBooking booking) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: AppCard(
                child: LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                    final Widget info = Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Text(
                              booking.id,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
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

                    if (!showActions) return info;

                    final Widget actions = Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: AppSpacing.xs,
                      children: <Widget>[
                        OutlinedButton(
                          onPressed: () => _preview(context),
                          child: Text(l10n.get('common.viewDetails')),
                        ),
                      ],
                    );

                    if (constraints.maxWidth < 560) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          info,
                          const SizedBox(height: AppSpacing.sm),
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
    );
  }

  void _preview(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context).get('dash.actionPreview'),
          ),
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
