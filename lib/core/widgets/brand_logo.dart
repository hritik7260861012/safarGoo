import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../constants/app_constants.dart';
import '../theme/app_colors.dart';

/// The SAFARGOO brand mark: a stylised road that forms an "S".
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 44, this.showShadow = true});

  final double size;
  final bool showShadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: AppColors.primaryGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(size * 0.3),
        boxShadow: showShadow
            ? <BoxShadow>[
                BoxShadow(
                  color: AppColors.primaryDark.withValues(alpha: 0.22),
                  blurRadius: size * 0.4,
                  offset: Offset(0, size * 0.14),
                ),
              ]
            : null,
      ),
      child: CustomPaint(
        painter: _RoadMarkPainter(),
        size: Size.square(size),
      ),
    );
  }
}

class _RoadMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double s = size.shortestSide;
    final Paint road = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.11
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final Path path = Path()
      ..moveTo(s * 0.3, s * 0.24)
      ..cubicTo(s * 0.72, s * 0.18, s * 0.74, s * 0.46, s * 0.5, s * 0.5)
      ..cubicTo(s * 0.26, s * 0.54, s * 0.28, s * 0.82, s * 0.7, s * 0.76);

    canvas.drawPath(path, road);

    final Paint dot = Paint()..color = AppColors.accent;
    canvas.drawCircle(Offset(s * 0.7, s * 0.76), s * 0.09, dot);

    final Paint start = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.06;
    canvas.drawCircle(Offset(s * 0.3, s * 0.24), s * 0.06, start);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Brand mark plus the SAFARGOO wordmark.
class BrandLogo extends StatelessWidget {
  const BrandLogo({
    super.key,
    this.markSize = 40,
    this.showWordmark = true,
    this.onTap,
    this.light = false,
    this.compact = false,
  });

  final double markSize;
  final bool showWordmark;
  final VoidCallback? onTap;
  final bool light;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color wordColor = light ? Colors.white : theme.colorScheme.onSurface;

    final Widget content = Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        BrandMark(size: markSize),
        if (showWordmark) ...<Widget>[
          SizedBox(width: markSize * 0.28),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                'SAFARGOO',
                style: theme.textTheme.titleLarge?.copyWith(
                  color: wordColor,
                  fontWeight: FontWeight.w700,
                  letterSpacing: compact ? 0.4 : 1.1,
                  height: 1.05,
                ),
              ),
              if (!compact)
                Text(
                  'TRAVEL · INDIA',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: light
                        ? Colors.white.withValues(alpha: 0.7)
                        : theme.colorScheme.onSurfaceVariant,
                    letterSpacing: 2.2,
                    fontSize: math.max(8, markSize * 0.18),
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
        ],
      ],
    );

    if (onTap == null) return content;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.sm),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: content,
      ),
    );
  }
}
