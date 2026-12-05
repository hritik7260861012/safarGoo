import 'package:material_ui/material_ui.dart';

import '../constants/app_constants.dart';

/// A section heading with an eyebrow label, title, description and action.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.eyebrow,
    this.subtitle,
    this.action,
    this.align = CrossAxisAlignment.start,
    this.maxWidth = 720,
  });

  final String title;
  final String? eyebrow;
  final String? subtitle;
  final Widget? action;
  final CrossAxisAlignment align;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool centered = align == CrossAxisAlignment.center;
    final Widget text = Column(
      crossAxisAlignment: align,
      children: <Widget>[
        if (eyebrow != null) ...<Widget>[
          Text(
            eyebrow!.toUpperCase(),
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.primary,
              letterSpacing: 1.4,
              fontWeight: FontWeight.w700,
            ),
            textAlign: centered ? TextAlign.center : TextAlign.start,
          ),
          const SizedBox(height: AppSpacing.xs),
        ],
        Text(
          title,
          style: theme.textTheme.headlineMedium,
          textAlign: centered ? TextAlign.center : TextAlign.start,
        ),
        if (subtitle != null) ...<Widget>[
          const SizedBox(height: AppSpacing.xs),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Text(
              subtitle!,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: centered ? TextAlign.center : TextAlign.start,
            ),
          ),
        ],
      ],
    );

    if (action == null) return text;

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (constraints.maxWidth < 640) {
          return Column(
            crossAxisAlignment: align,
            children: <Widget>[
              text,
              const SizedBox(height: AppSpacing.md),
              action!,
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            Expanded(child: text),
            const SizedBox(width: AppSpacing.lg),
            action!,
          ],
        );
      },
    );
  }
}
