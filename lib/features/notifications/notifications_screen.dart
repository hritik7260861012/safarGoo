import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/data/demo_data.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_empty_state.dart';
import '../../core/widgets/app_page_header.dart';
import '../../core/widgets/demo_notice.dart';
import '../../core/widgets/responsive_container.dart';
import '../../models/notification_item.dart';

/// Demonstration notification inbox with local read state.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late List<NotificationItem> _items;

  @override
  void initState() {
    super.initState();
    _items = List<NotificationItem>.of(DemoData.notifications);
  }

  void _markAllRead() {
    setState(() {
      _items = _items
          .map((NotificationItem item) => item.copyWith(read: true))
          .toList(growable: false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final int unread = _items.where((NotificationItem i) => !i.read).length;

    return ResponsiveContainer(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          AppPageHeader(
            eyebrow: l10n.get('common.notifications'),
            title: l10n.get('notifications.title'),
            subtitle: l10n.get('notifications.subtitle'),
            actions: <Widget>[
              AppButton(
                label: l10n.get('notifications.markAllRead'),
                icon: Icons.done_all_rounded,
                variant: AppButtonVariant.outline,
                onPressed: unread == 0 ? null : _markAllRead,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          DemoNotice(
            message: l10n.get('notifications.demoNotice'),
            dense: true,
          ),
          const SizedBox(height: AppSpacing.lg),
          if (_items.isEmpty)
            AppEmptyState(
              icon: Icons.notifications_none_rounded,
              title: l10n.get('notifications.empty.title'),
              message: l10n.get('notifications.empty.body'),
            )
          else
            Column(
              children: _items
                  .map(
                    (NotificationItem item) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: AppCard(
                        color: item.read
                            ? null
                            : theme.colorScheme.primary.withValues(alpha: 0.04),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                              height: 42,
                              width: 42,
                              decoration: BoxDecoration(
                                color: _toneColor(item.type)
                                    .withValues(alpha: 0.12),
                                borderRadius:
                                    BorderRadius.circular(AppRadius.sm),
                              ),
                              child: Icon(
                                _icon(item.type),
                                size: 20,
                                color: _toneColor(item.type),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Row(
                                    children: <Widget>[
                                      Expanded(
                                        child: Text(
                                          l10n.get(item.titleKey),
                                          style: theme.textTheme.titleSmall,
                                        ),
                                      ),
                                      if (!item.read)
                                        Container(
                                          height: 8,
                                          width: 8,
                                          decoration: const BoxDecoration(
                                            color: AppColors.accentDeep,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    l10n.get(item.bodyKey),
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                      height: 1.5,
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.xs),
                                  Wrap(
                                    spacing: AppSpacing.xs,
                                    runSpacing: AppSpacing.xxs,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: <Widget>[
                                      AppBadge(
                                        label: l10n.get(_typeKey(item.type)),
                                        tone: _badgeTone(item.type),
                                        dense: true,
                                      ),
                                      Text(
                                        l10n.get(item.timeKey),
                                        style: theme.textTheme.labelSmall
                                            ?.copyWith(
                                          color: theme
                                              .colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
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

  static String _typeKey(NotificationType type) => switch (type) {
        NotificationType.booking => 'notifications.type.booking',
        NotificationType.payment => 'notifications.type.payment',
        NotificationType.owner => 'notifications.type.owner',
        NotificationType.partner => 'notifications.type.partner',
        NotificationType.admin => 'notifications.type.admin',
      };

  static IconData _icon(NotificationType type) => switch (type) {
        NotificationType.booking => Icons.event_available_outlined,
        NotificationType.payment => Icons.payments_outlined,
        NotificationType.owner => Icons.directions_car_outlined,
        NotificationType.partner => Icons.handshake_outlined,
        NotificationType.admin => Icons.campaign_outlined,
      };

  static Color _toneColor(NotificationType type) => switch (type) {
        NotificationType.booking => AppColors.primary,
        NotificationType.payment => AppColors.success,
        NotificationType.owner => AppColors.info,
        NotificationType.partner => const Color(0xFF7A5AA6),
        NotificationType.admin => AppColors.accentDeep,
      };

  static AppBadgeTone _badgeTone(NotificationType type) => switch (type) {
        NotificationType.booking => AppBadgeTone.primary,
        NotificationType.payment => AppBadgeTone.success,
        NotificationType.owner => AppBadgeTone.info,
        NotificationType.partner => AppBadgeTone.neutral,
        NotificationType.admin => AppBadgeTone.accent,
      };
}
