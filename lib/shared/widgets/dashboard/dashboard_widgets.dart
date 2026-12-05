import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_badge.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_dialog.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../models/user_role.dart';

enum DashboardTone { primary, accent, success, warning, error, info }

Color dashboardToneColor(DashboardTone tone, BuildContext context) {
  final ColorScheme scheme = Theme.of(context).colorScheme;
  return switch (tone) {
    DashboardTone.primary => scheme.primary,
    DashboardTone.accent => AppColors.accentDeep,
    DashboardTone.success => AppColors.success,
    DashboardTone.warning => AppColors.warning,
    DashboardTone.error => scheme.error,
    DashboardTone.info => AppColors.info,
  };
}

AppBadgeTone dashboardBadgeTone(DashboardTone tone) => switch (tone) {
      DashboardTone.primary => AppBadgeTone.primary,
      DashboardTone.accent => AppBadgeTone.accent,
      DashboardTone.success => AppBadgeTone.success,
      DashboardTone.warning => AppBadgeTone.warning,
      DashboardTone.error => AppBadgeTone.error,
      DashboardTone.info => AppBadgeTone.info,
    };

class DashboardStat {
  const DashboardStat({
    required this.label,
    required this.value,
    required this.icon,
    this.trend,
    this.tone = DashboardTone.primary,
  });

  final String label;
  final String value;
  final IconData icon;
  final String? trend;
  final DashboardTone tone;
}

class DashboardQuickAction {
  const DashboardQuickAction({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
}

class DashboardActivity {
  const DashboardActivity({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.icon,
    this.tone = DashboardTone.primary,
  });

  final String title;
  final String subtitle;
  final String time;
  final IconData icon;
  final DashboardTone tone;
}

/// The overview layout shared by every role, populated with role-specific data.
class DashboardOverview extends StatelessWidget {
  const DashboardOverview({
    super.key,
    required this.role,
    required this.stats,
    required this.quickActions,
    required this.activities,
    required this.chartTitle,
    required this.chartCaption,
    required this.chartValues,
    required this.chartLabels,
    this.chartTone = DashboardTone.primary,
  });

  final UserRole role;
  final List<DashboardStat> stats;
  final List<DashboardQuickAction> quickActions;
  final List<DashboardActivity> activities;
  final String chartTitle;
  final String chartCaption;
  final List<double> chartValues;
  final List<String> chartLabels;
  final DashboardTone chartTone;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _WelcomeCard(role: role),
        const SizedBox(height: AppSpacing.lg),
        DashboardStatsGrid(stats: stats),
        const SizedBox(height: AppSpacing.lg),
        AppSectionCard(
          title: l10n.get('dash.quickActions'),
          child: Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: quickActions
                .map(
                  (DashboardQuickAction action) => OutlinedButton.icon(
                    onPressed: action.onTap,
                    icon: Icon(action.icon, size: 17),
                    label: Text(action.label),
                  ),
                )
                .toList(growable: false),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final Widget chart = DashboardBarChart(
              title: chartTitle,
              caption: chartCaption,
              values: chartValues,
              labels: chartLabels,
              tone: chartTone,
            );
            final Widget activity = DashboardActivityList(activities: activities);
            if (constraints.maxWidth < 900) {
              return Column(
                children: <Widget>[
                  chart,
                  const SizedBox(height: AppSpacing.lg),
                  activity,
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(flex: 3, child: chart),
                const SizedBox(width: AppSpacing.lg),
                Expanded(flex: 2, child: activity),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _WelcomeCard extends StatelessWidget {
  const _WelcomeCard({required this.role});

  final UserRole role;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final Color accent = role.accent;
    final Color deep = Color.lerp(accent, Colors.black, 0.35)!;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.xl),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: <Color>[accent, deep],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: <Widget>[
            Positioned(
              right: -20,
              top: -30,
              child: Icon(
                role.icon,
                size: 150,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                AppBadge(
                  label: l10n.get('dash.badge'),
                  tone: AppBadgeTone.accent,
                  dense: true,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  l10n.get(
                    'dash.welcome',
                    params: <String, String>{
                      'name': l10n.get('profile.demoName'),
                    },
                  ),
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: Text(
                    l10n.get(
                      'dash.welcomeSub',
                      params: <String, String>{
                        'role': l10n.get(role.labelKey),
                      },
                    ),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class DashboardStatsGrid extends StatelessWidget {
  const DashboardStatsGrid({super.key, required this.stats});

  final List<DashboardStat> stats;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        final int columns = width < 600 ? 2 : (width < 900 ? 2 : 4);
        final double itemWidth =
            (width - AppSpacing.md * (columns - 1)) / columns;
        return Wrap(
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.md,
          children: stats
              .map(
                (DashboardStat stat) => SizedBox(
                  width: itemWidth,
                  child: DashboardStatCard(stat: stat),
                ),
              )
              .toList(growable: false),
        );
      },
    );
  }
}

class DashboardStatCard extends StatelessWidget {
  const DashboardStatCard({super.key, required this.stat});

  final DashboardStat stat;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color color = dashboardToneColor(stat.tone, context);

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Icon(stat.icon, size: 20, color: color),
              ),
              const Spacer(),
              if (stat.trend != null)
                Row(
                  children: <Widget>[
                    const Icon(
                      Icons.trending_up_rounded,
                      size: 13,
                      color: AppColors.success,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      stat.trend!,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppColors.success,
                      ),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            stat.value,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            stat.label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class DashboardBarChart extends StatelessWidget {
  const DashboardBarChart({
    super.key,
    required this.title,
    required this.caption,
    required this.values,
    required this.labels,
    this.tone = DashboardTone.primary,
  });

  final String title;
  final String caption;
  final List<double> values;
  final List<String> labels;
  final DashboardTone tone;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color color = dashboardToneColor(tone, context);
    final double maxValue = values.isEmpty
        ? 1
        : values.reduce((double a, double b) => math.max(a, b));

    return AppSectionCard(
      title: title,
      description: caption,
      child: values.isEmpty
          ? Text(
              AppLocalizations.of(context).get('dash.noRecords.body'),
              style: theme.textTheme.bodySmall,
            )
          : SizedBox(
              height: 170,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  for (int i = 0; i < values.length; i++)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: <Widget>[
                            Text(
                              values[i].toStringAsFixed(0),
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              height: math.max(
                                8,
                                (values[i] / maxValue) * 112,
                              ),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: <Color>[
                                    color,
                                    color.withValues(alpha: 0.55),
                                  ],
                                ),
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(6),
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              i < labels.length ? labels[i] : '',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                                fontSize: 10,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}

class DashboardActivityList extends StatelessWidget {
  const DashboardActivityList({super.key, required this.activities});

  final List<DashboardActivity> activities;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    return AppSectionCard(
      title: l10n.get('dash.recentActivity'),
      child: activities.isEmpty
          ? AppEmptyState(
              title: l10n.get('dash.noRecords.title'),
              message: l10n.get('dash.noRecords.body'),
              icon: Icons.history_rounded,
            )
          : Column(
              children: <Widget>[
                for (int i = 0; i < activities.length; i++) ...<Widget>[
                  _ActivityRow(activity: activities[i]),
                  if (i != activities.length - 1)
                    Divider(
                      height: AppSpacing.lg,
                      color: theme.colorScheme.outlineVariant,
                    ),
                ],
              ],
            ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.activity});

  final DashboardActivity activity;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color color = dashboardToneColor(activity.tone, context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          height: 34,
          width: 34,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(activity.icon, size: 17, color: color),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(activity.title, style: theme.textTheme.titleSmall),
              const SizedBox(height: 1),
              Text(
                activity.subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.xs),
        Text(
          activity.time,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class DashboardFormField {
  const DashboardFormField({required this.child, this.fullWidth = false});

  final Widget child;
  final bool fullWidth;
}

class DashboardFormCard extends StatelessWidget {
  const DashboardFormCard({
    super.key,
    required this.title,
    required this.fields,
    required this.submitLabel,
    required this.onSubmit,
    this.subtitle,
    this.note,
  });

  final String title;
  final String? subtitle;
  final List<DashboardFormField> fields;
  final String submitLabel;
  final VoidCallback onSubmit;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(title, style: theme.textTheme.titleMedium),
          if (subtitle != null) ...<Widget>[
            const SizedBox(height: AppSpacing.xxs),
            Text(
              subtitle!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.lg),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final bool singleColumn = constraints.maxWidth < 640;
              final double itemWidth = singleColumn
                  ? constraints.maxWidth
                  : (constraints.maxWidth - AppSpacing.md) / 2;
              return Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.md,
                children: fields
                    .map(
                      (DashboardFormField field) => SizedBox(
                        width: field.fullWidth
                            ? constraints.maxWidth
                            : itemWidth,
                        child: field.child,
                      ),
                    )
                    .toList(growable: false),
              );
            },
          ),
          if (note != null) ...<Widget>[
            const SizedBox(height: AppSpacing.md),
            Text(
              note!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.lg),
          Align(
            alignment: Alignment.centerRight,
            child: AppButton(
              label: submitLabel,
              icon: Icons.check_rounded,
              onPressed: onSubmit,
            ),
          ),
        ],
      ),
    );
  }
}

class DashboardSettingItem {
  const DashboardSettingItem({
    required this.label,
    required this.description,
    required this.value,
    this.icon,
  });

  final String label;
  final String description;
  final bool value;
  final IconData? icon;
}

class DashboardSettingsList extends StatefulWidget {
  const DashboardSettingsList({super.key, required this.items});

  final List<DashboardSettingItem> items;

  @override
  State<DashboardSettingsList> createState() => _DashboardSettingsListState();
}

class _DashboardSettingsListState extends State<DashboardSettingsList> {
  late List<bool> _values;

  @override
  void initState() {
    super.initState();
    _values = widget.items.map((DashboardSettingItem i) => i.value).toList();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return AppCard(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Column(
        children: <Widget>[
          for (int i = 0; i < widget.items.length; i++)
            SwitchListTile.adaptive(
              value: _values[i],
              onChanged: (bool value) {
                setState(() => _values[i] = value);
                showPreviewSnackBar(context, l10n.get('dash.savePreview'));
              },
              secondary: widget.items[i].icon == null
                  ? null
                  : Icon(widget.items[i].icon),
              title: Text(widget.items[i].label),
              subtitle: Text(widget.items[i].description),
            ),
        ],
      ),
    );
  }
}

class DashboardImageUpload extends StatelessWidget {
  const DashboardImageUpload({
    super.key,
    required this.title,
    required this.description,
    required this.buttonLabel,
    required this.onPressed,
    this.note,
  });

  final String title;
  final String description;
  final String buttonLabel;
  final VoidCallback onPressed;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.cloud_upload_outlined,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(title, style: theme.textTheme.titleSmall),
          const SizedBox(height: 4),
          Text(
            description,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppButton(
            label: buttonLabel,
            icon: Icons.add_photo_alternate_outlined,
            variant: AppButtonVariant.outline,
            onPressed: onPressed,
          ),
          if (note != null) ...<Widget>[
            const SizedBox(height: AppSpacing.sm),
            Text(
              note!,
              textAlign: TextAlign.center,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class DashboardRequestItem {
  const DashboardRequestItem({
    required this.id,
    required this.customer,
    required this.vehicle,
    required this.route,
    required this.date,
    this.tone = DashboardTone.warning,
  });

  final String id;
  final String customer;
  final String vehicle;
  final String route;
  final String date;
  final DashboardTone tone;
}

class DashboardRequestList extends StatefulWidget {
  const DashboardRequestList({
    super.key,
    required this.items,
    required this.acceptLabel,
    required this.declineLabel,
  });

  final List<DashboardRequestItem> items;
  final String acceptLabel;
  final String declineLabel;

  @override
  State<DashboardRequestList> createState() => _DashboardRequestListState();
}

class _DashboardRequestListState extends State<DashboardRequestList> {
  final Set<String> _handled = <String>{};

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    if (widget.items.isEmpty) {
      return AppEmptyState(
        title: l10n.get('dash.noRecords.title'),
        message: l10n.get('dash.noRecords.body'),
        icon: Icons.inbox_outlined,
      );
    }

    return Column(
      children: widget.items.map((DashboardRequestItem item) {
        final bool handled = _handled.contains(item.id);
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        '${item.id} · ${item.customer}',
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                    AppBadge(
                      label: handled
                          ? l10n.get('dash.approved')
                          : l10n.get('dash.pending'),
                      tone: handled
                          ? AppBadgeTone.success
                          : AppBadgeTone.warning,
                      dense: true,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '${item.vehicle} · ${item.route}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.date,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                if (!handled) ...<Widget>[
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: <Widget>[
                      FilledButton(
                        onPressed: () {
                          setState(() => _handled.add(item.id));
                          showPreviewSnackBar(
                            context,
                            l10n.get('dash.actionPreview'),
                          );
                        },
                        child: Text(widget.acceptLabel),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      OutlinedButton(
                        onPressed: () {
                          setState(() => _handled.add(item.id));
                          showPreviewSnackBar(
                            context,
                            l10n.get('dash.actionPreview'),
                          );
                        },
                        child: Text(widget.declineLabel),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      }).toList(growable: false),
    );
  }
}

class DashboardLinkItem {
  const DashboardLinkItem({
    required this.label,
    required this.icon,
    required this.onTap,
    this.description,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final String? description;
}

class DashboardLinkList extends StatelessWidget {
  const DashboardLinkList({super.key, required this.items});

  final List<DashboardLinkItem> items;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return AppCard(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Column(
        children: items
            .map(
              (DashboardLinkItem item) => ListTile(
                leading: Icon(item.icon, size: 20),
                title: Text(item.label),
                subtitle: item.description == null
                    ? null
                    : Text(item.description!),
                trailing: Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                onTap: item.onTap,
              ),
            )
            .toList(growable: false),
      ),
    );
  }
}
