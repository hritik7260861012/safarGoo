import 'package:material_ui/material_ui.dart';

import '../constants/app_constants.dart';
import '../theme/app_colors.dart';

/// A centered, max-width content column with responsive horizontal padding.
class ResponsiveContainer extends StatelessWidget {
  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth = AppConstants.maxContentWidth,
    this.padding,
    this.alignment = Alignment.topCenter,
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry? padding;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final EdgeInsetsGeometry resolvedPadding = padding ??
        EdgeInsets.symmetric(horizontal: _horizontalPadding(width));

    return Align(
      alignment: alignment,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(padding: resolvedPadding, child: child),
      ),
    );
  }

  static double _horizontalPadding(double width) {
    if (width < 600) return AppSpacing.md;
    if (width < 850) return AppSpacing.lg;
    if (width < 1200) return AppSpacing.xl;
    return AppSpacing.xxl;
  }
}

/// A full-width section band with an optional tinted background.
class ContentBand extends StatelessWidget {
  const ContentBand({
    super.key,
    required this.child,
    this.background,
    this.verticalPadding = AppSpacing.xxl,
    this.maxWidth = AppConstants.maxContentWidth,
  });

  final Widget child;
  final Color? background;
  final double verticalPadding;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      color: background ??
          (isDark ? Colors.transparent : AppColors.background),
      padding: EdgeInsets.symmetric(vertical: verticalPadding),
      child: ResponsiveContainer(maxWidth: maxWidth, child: child),
    );
  }
}
