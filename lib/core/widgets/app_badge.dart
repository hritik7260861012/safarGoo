import 'package:material_ui/material_ui.dart';

import '../constants/app_constants.dart';
import '../theme/app_colors.dart';

enum AppBadgeTone { neutral, primary, accent, success, warning, error, info }

/// A small pill badge used for demo labels, statuses and metadata.
class AppBadge extends StatelessWidget {
  const AppBadge({
    super.key,
    required this.label,
    this.tone = AppBadgeTone.neutral,
    this.icon,
    this.dense = false,
  });

  final String label;
  final AppBadgeTone tone;
  final IconData? icon;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;
    final (Color background, Color foreground) = _colors(isDark);

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        // When the badge is given a bounded width (inside a card, column or
        // wrap) the label is allowed to wrap onto a second line instead of
        // overflowing. In an unbounded row the label keeps its natural size.
        final bool bounded = constraints.hasBoundedWidth;
        final Widget labelText = Text(
          label,
          maxLines: bounded ? 2 : null,
          overflow: bounded ? TextOverflow.ellipsis : null,
          style: theme.textTheme.labelSmall?.copyWith(
            color: foreground,
            fontWeight: FontWeight.w600,
          ),
        );

        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: dense ? 8 : 10,
            vertical: dense ? 4 : 6,
          ),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(color: foreground.withValues(alpha: 0.18)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (icon != null) ...<Widget>[
                Icon(icon, size: dense ? 12 : 14, color: foreground),
                const SizedBox(width: 4),
              ],
              if (bounded) Flexible(child: labelText) else labelText,
            ],
          ),
        );
      },
    );
  }

  (Color, Color) _colors(bool isDark) {
    switch (tone) {
      case AppBadgeTone.neutral:
        return (
          isDark ? AppColors.darkSurfaceMuted : AppColors.surfaceMuted,
          isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
        );
      case AppBadgeTone.primary:
        return (
          isDark
              ? AppColors.primaryDark
              : AppColors.primary.withValues(alpha: 0.1),
          isDark ? AppColors.darkPrimary : AppColors.primary,
        );
      case AppBadgeTone.accent:
        return (
          isDark
              ? AppColors.accent.withValues(alpha: 0.16)
              : AppColors.accentSoft,
          isDark ? AppColors.accent : AppColors.accentDeep,
        );
      case AppBadgeTone.success:
        return (
          isDark
              ? AppColors.success.withValues(alpha: 0.18)
              : AppColors.successSoft,
          isDark ? const Color(0xFF6ED8A1) : AppColors.success,
        );
      case AppBadgeTone.warning:
        return (
          isDark
              ? AppColors.warning.withValues(alpha: 0.18)
              : AppColors.warningSoft,
          isDark ? const Color(0xFFF0B45A) : AppColors.warning,
        );
      case AppBadgeTone.error:
        return (
          isDark
              ? AppColors.error.withValues(alpha: 0.22)
              : AppColors.errorSoft,
          isDark ? const Color(0xFFFFA9A2) : AppColors.error,
        );
      case AppBadgeTone.info:
        return (
          isDark
              ? AppColors.info.withValues(alpha: 0.2)
              : AppColors.infoSoft,
          isDark ? const Color(0xFF9DBBFF) : AppColors.info,
        );
    }
  }
}
