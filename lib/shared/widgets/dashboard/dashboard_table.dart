import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/app_badge.dart';
import '../../../core/widgets/app_card.dart';

/// A simple responsive table used by the administrative dashboards.
///
/// It scrolls horizontally on narrow screens rather than squashing columns.
class DashboardTable extends StatelessWidget {
  const DashboardTable({
    super.key,
    required this.columns,
    required this.rows,
    this.minWidth = 640,
  });

  final List<String> columns;
  final List<List<Widget>> rows;
  final double minWidth;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final List<double> flexes = _flexes(columns.length);

    return AppCard(
      padding: EdgeInsets.zero,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double width =
              constraints.maxWidth < minWidth ? minWidth : constraints.maxWidth;
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: width,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Container(
                    color: theme.colorScheme.surfaceContainerLow,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.sm,
                    ),
                    child: Row(
                      children: <Widget>[
                        for (int i = 0; i < columns.length; i++)
                          Expanded(
                            flex: flexes[i].toInt(),
                            child: Text(
                              columns[i],
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  for (int r = 0; r < rows.length; r++) ...<Widget>[
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      child: Row(
                        children: <Widget>[
                          for (int c = 0; c < columns.length; c++)
                            Expanded(
                              flex: flexes[c].toInt(),
                              child: c < rows[r].length
                                  ? rows[r][c]
                                  : const SizedBox.shrink(),
                            ),
                        ],
                      ),
                    ),
                    if (r != rows.length - 1)
                      Divider(
                        height: 1,
                        color: theme.colorScheme.outlineVariant,
                      ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  static List<double> _flexes(int count) {
    if (count == 0) return const <double>[];
    if (count == 1) return const <double>[1];
    // Give the first and last columns a little more room.
    final List<double> result = <double>[];
    for (int i = 0; i < count; i++) {
      if (i == 0) {
        result.add(1.4);
      } else if (i == count - 1) {
        result.add(1.2);
      } else {
        result.add(1);
      }
    }
    return result;
  }
}

/// A status pill with a consistent tone for dashboard records.
class DashboardStatusPill extends StatelessWidget {
  const DashboardStatusPill({
    super.key,
    required this.label,
    this.tone = AppBadgeTone.neutral,
  });

  final String label;
  final AppBadgeTone tone;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: AppBadge(label: label, tone: tone, dense: true),
    );
  }
}

/// A small two-line cell used inside dashboard tables.
class DashboardTableCell extends StatelessWidget {
  const DashboardTableCell({super.key, required this.title, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          title,
          style: theme.textTheme.bodySmall,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (subtitle != null)
          Text(
            subtitle!,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
      ],
    );
  }
}
