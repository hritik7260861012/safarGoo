import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../constants/app_constants.dart';
import '../theme/app_colors.dart';
import '../localization/app_localizations.dart';

/// Offline, resolution-independent artwork used across Phase 1.
///
/// Real photography is intentionally not shipped yet, so every visual is a
/// clearly illustrative vector composition rather than a pretend listing photo.

class HeroArt extends StatelessWidget {
  const HeroArt({super.key, this.height = 420});

  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.xl),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: AppColors.heroGradient,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final double w = constraints.maxWidth;
              final double h = constraints.maxHeight;
              return Stack(
                children: <Widget>[
                  Positioned.fill(
                    child: CustomPaint(painter: _ScenicPainter()),
                  ),
                  Positioned(
                    right: -w * 0.04,
                    bottom: h * 0.03,
                    width: w * 0.56,
                    height: h * 0.3,
                    child: CustomPaint(
                      painter: _CarSilhouettePainter(
                        bodyColor: Colors.white.withValues(alpha: 0.96),
                        windowColor: const Color(0xFF0A2A25)
                            .withValues(alpha: 0.55),
                        wheelColor: const Color(0xFF0B1F1B),
                      ),
                    ),
                  ),
                  Positioned(
                    left: w * 0.06,
                    top: h * 0.08,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.22),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          const Icon(
                            Icons.route_rounded,
                            size: 14,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            AppLocalizations.of(context).get(
                              'home.hero.mapBadge',
                            ),
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                                  color: Colors.white,
                                  letterSpacing: 1.2,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Vehicle artwork keyed by category palette.
class CarArt extends StatelessWidget {
  const CarArt({
    super.key,
    required this.categoryId,
    this.height = 150,
    this.badge,
    this.borderRadius = AppRadius.lg,
    this.padding = const EdgeInsets.all(14),
  });

  final String categoryId;
  final double height;
  final Widget? badge;
  final double borderRadius;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final List<Color> colors = AppColors.categoryGradients[categoryId] ??
        AppColors.categoryGradients['other']!;

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: <Widget>[
              const Positioned.fill(
                child: CustomPaint(painter: _PatternPainter()),
              ),
              Padding(
                padding: padding,
                child: Align(
                  alignment: Alignment.center,
                  child: CustomPaint(
                    painter: _CarSilhouettePainter(
                      bodyColor: Colors.white.withValues(alpha: 0.95),
                      windowColor: const Color(0xFF0B2320)
                          .withValues(alpha: 0.5),
                      wheelColor: const Color(0xFF0B1F1B),
                    ),
                    size: Size.infinite,
                  ),
                ),
              ),
              if (badge != null)
                Positioned(top: 12, left: 12, child: badge!),
            ],
          ),
        ),
      ),
    );
  }
}

/// Destination artwork with a landmark glyph and topographic lines.
class DestinationArt extends StatelessWidget {
  const DestinationArt({
    super.key,
    required this.destinationId,
    required this.icon,
    this.height = 170,
    this.borderRadius = AppRadius.lg,
  });

  final String destinationId;
  final IconData icon;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final List<Color> colors = AppColors.destinationGradients[destinationId] ??
        AppColors.destinationGradients['jaipur']!;

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: <Widget>[
              const Positioned.fill(
                child: CustomPaint(painter: _TopoPainter()),
              ),
              Positioned(
                right: -18,
                bottom: -18,
                child: Icon(
                  icon,
                  size: height * 0.72,
                  color: Colors.white.withValues(alpha: 0.16),
                ),
              ),
              Positioned(
                left: 16,
                top: 16,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Icon(icon, size: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A compact decorative panel used inside onboarding slides.
class OnboardingArt extends StatelessWidget {
  const OnboardingArt({
    super.key,
    required this.index,
    this.height = 300,
  });

  final int index;
  final double height;

  @override
  Widget build(BuildContext context) {
    final List<Color> colors = switch (index) {
      0 => AppColors.heroGradient,
      1 => AppColors.destinationGradients['udaipur']!,
      _ => AppColors.categoryGradients['luxury']!,
    };

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.xl),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: <Widget>[
              const Positioned.fill(
                child: CustomPaint(painter: _TopoPainter()),
              ),
              Positioned(
                left: 20,
                top: 20,
                child: Icon(
                  switch (index) {
                    0 => Icons.travel_explore_rounded,
                    1 => Icons.map_outlined,
                    _ => Icons.key_rounded,
                  },
                  size: 30,
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
              Positioned(
                left: 24,
                right: 24,
                bottom: height * 0.14,
                child: index == 1
                    ? _RoutePreview()
                    : CustomPaint(
                        painter: _CarSilhouettePainter(
                          bodyColor: Colors.white.withValues(alpha: 0.95),
                          windowColor: const Color(0xFF0B2320)
                              .withValues(alpha: 0.5),
                          wheelColor: const Color(0xFF0B1F1B),
                        ),
                        size: Size(double.infinity, height * 0.3),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoutePreview extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const _RouteDot(filled: true),
        Expanded(
          child: Container(
            height: 2,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            color: Colors.white.withValues(alpha: 0.6),
          ),
        ),
        const _RouteDot(filled: false),
      ],
    );
  }
}

class _RouteDot extends StatelessWidget {
  const _RouteDot({required this.filled});

  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 14,
      width: 14,
      decoration: BoxDecoration(
        color: filled ? Colors.white : Colors.transparent,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2.5),
      ),
    );
  }
}

class _CarSilhouettePainter extends CustomPainter {
  _CarSilhouettePainter({
    required this.bodyColor,
    required this.windowColor,
    required this.wheelColor,
  });

  final Color bodyColor;
  final Color windowColor;
  final Color wheelColor;

  @override
  void paint(Canvas canvas, Size size) {
    final double scale = math.min(size.width / 100, size.height / 50);
    if (scale <= 0) return;

    canvas.save();
    canvas.translate(
      (size.width - 100 * scale) / 2,
      (size.height - 50 * scale) / 2,
    );
    canvas.scale(scale);

    final Paint shadow = Paint()
      ..color = Colors.black.withValues(alpha: 0.18);
    canvas.drawOval(const Rect.fromLTWH(8, 40, 84, 8), shadow);

    final Path body = Path()
      ..moveTo(5, 34)
      ..lineTo(13, 29)
      ..quadraticBezierTo(21, 17, 35, 16)
      ..lineTo(58, 16)
      ..quadraticBezierTo(70, 17, 80, 27)
      ..lineTo(90, 30)
      ..quadraticBezierTo(95, 31, 95, 36)
      ..lineTo(95, 40)
      ..lineTo(5, 40)
      ..close();
    canvas.drawPath(body, Paint()..color = bodyColor);

    final Paint window = Paint()..color = windowColor;
    final Path frontWindow = Path()
      ..moveTo(23, 27)
      ..quadraticBezierTo(28, 20, 36, 19.5)
      ..lineTo(48, 19.5)
      ..lineTo(48, 27)
      ..close();
    final Path rearWindow = Path()
      ..moveTo(52, 19.5)
      ..lineTo(60, 19.5)
      ..quadraticBezierTo(68, 20, 75, 27)
      ..lineTo(52, 27)
      ..close();
    canvas.drawPath(frontWindow, window);
    canvas.drawPath(rearWindow, window);

    final Paint wheel = Paint()..color = wheelColor;
    final Paint hub = Paint()..color = Colors.white.withValues(alpha: 0.8);
    for (final double x in <double>[26, 76]) {
      canvas.drawCircle(Offset(x, 40), 7, wheel);
      canvas.drawCircle(Offset(x, 40), 3, hub);
    }

    final Paint trim = Paint()
      ..color = Colors.black.withValues(alpha: 0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;
    canvas.drawLine(const Offset(10, 34), const Offset(90, 34), trim);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _CarSilhouettePainter oldDelegate) =>
      oldDelegate.bodyColor != bodyColor ||
      oldDelegate.windowColor != windowColor ||
      oldDelegate.wheelColor != wheelColor;
}

class _ScenicPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    canvas.drawCircle(
      Offset(w * 0.78, h * 0.24),
      h * 0.16,
      Paint()..color = AppColors.accent.withValues(alpha: 0.16),
    );
    canvas.drawCircle(
      Offset(w * 0.78, h * 0.24),
      h * 0.095,
      Paint()..color = AppColors.accent.withValues(alpha: 0.9),
    );

    final Path farHills = Path()
      ..moveTo(0, h * 0.64)
      ..quadraticBezierTo(w * 0.16, h * 0.48, w * 0.34, h * 0.6)
      ..quadraticBezierTo(w * 0.52, h * 0.72, w * 0.68, h * 0.56)
      ..quadraticBezierTo(w * 0.86, h * 0.4, w, h * 0.6)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(
      farHills,
      Paint()..color = const Color(0xFF0B5B4F).withValues(alpha: 0.5),
    );

    final Path nearHills = Path()
      ..moveTo(0, h * 0.74)
      ..quadraticBezierTo(w * 0.24, h * 0.6, w * 0.48, h * 0.74)
      ..quadraticBezierTo(w * 0.74, h * 0.88, w, h * 0.68)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(
      nearHills,
      Paint()..color = const Color(0xFF063B34).withValues(alpha: 0.85),
    );

    final Path road = Path()
      ..moveTo(w * 0.44, h * 0.68)
      ..lineTo(w * 0.56, h * 0.68)
      ..lineTo(w * 0.94, h)
      ..lineTo(w * 0.06, h)
      ..close();
    canvas.drawPath(
      road,
      Paint()..color = const Color(0xFF09231F).withValues(alpha: 0.8),
    );

    final Paint dash = Paint()
      ..color = Colors.white.withValues(alpha: 0.75)
      ..strokeCap = StrokeCap.round
      ..strokeWidth = w * 0.006;
    for (double t = 0.72; t < 1; t += 0.08) {
      final double y1 = h * t;
      final double y2 = h * (t + 0.035);
      final double half = (t - 0.68) * w * 0.5;
      canvas.drawLine(
        Offset(w * 0.5, y1),
        Offset(w * 0.5, math.min(y2, h)),
        dash..strokeWidth = w * 0.006 * (1 + (t - 0.68) * 3),
      );
      if (half > w * 0.2) break;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PatternPainter extends CustomPainter {
  const _PatternPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final Paint circle = Paint()
      ..color = Colors.white.withValues(alpha: 0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawCircle(
      Offset(size.width * 0.86, size.height * 0.18),
      size.height * 0.34,
      circle,
    );
    canvas.drawCircle(
      Offset(size.width * 0.86, size.height * 0.18),
      size.height * 0.5,
      circle,
    );

    final Paint line = Paint()
      ..color = Colors.white.withValues(alpha: 0.05)
      ..strokeWidth = 1;
    for (double x = -size.height; x < size.width; x += 22) {
      canvas.drawLine(
        Offset(x, size.height),
        Offset(x + size.height, 0),
        line,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TopoPainter extends CustomPainter {
  const _TopoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final Paint stroke = Paint()
      ..color = Colors.white.withValues(alpha: 0.09)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final Offset center = Offset(size.width * 0.82, size.height * 0.7);
    for (int i = 1; i <= 5; i++) {
      final double radius = size.height * 0.18 * i;
      final Path path = Path();
      for (double angle = 0; angle <= math.pi * 2; angle += 0.16) {
        final double wobble = math.sin(angle * 3 + i) * 6;
        final double x = center.dx + math.cos(angle) * (radius + wobble);
        final double y = center.dy + math.sin(angle) * (radius * 0.72 + wobble);
        if (angle == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      path.close();
      canvas.drawPath(path, stroke);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
