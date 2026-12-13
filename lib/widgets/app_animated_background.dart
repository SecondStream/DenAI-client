import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';

enum AppBackgroundType {
  none,
  topographic,
  auroraHeader,
}

class AppAnimatedBackground extends StatefulWidget {
  final AppBackgroundType type;

  const AppAnimatedBackground({
    super.key,
    this.type = AppBackgroundType.topographic,
  });

  @override
  State<AppAnimatedBackground> createState() => _AppAnimatedBackgroundState();
}

class _AppAnimatedBackgroundState extends State<AppAnimatedBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 24),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.type == AppBackgroundType.none) {
      return const SizedBox.shrink();
    }

    final primaryColor = Theme.of(context).colorScheme.primary;
    final onSurfaceColor = Theme.of(context).colorScheme.onSurface;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return CustomPaint(
          size: Size.infinite,
          painter: switch (widget.type) {
            AppBackgroundType.topographic => _TopographicWavesPainter(
              progress: _controller.value,
              lineColor: onSurfaceColor,
            ),
            AppBackgroundType.auroraHeader => _AuroraHeaderPainter(
              progress: _controller.value,
              accentColor: primaryColor,
            ),
            AppBackgroundType.none => null,
          },
        );
      },
    );
  }
}

class _TopographicWavesPainter extends CustomPainter {
  final double progress;
  final Color lineColor;

  _TopographicWavesPainter({
    required this.progress,
    required this.lineColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final t = progress * 2 * math.pi;
    const waveCount = 14;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    for (int i = 0; i < waveCount; i++) {
      final ratio = i / (waveCount - 1);
      final opacity = 0.03 + 0.04 * math.sin(ratio * math.pi);
      paint.color = lineColor.withValues(alpha: opacity);

      final path = Path();
      final baseY = size.height * (0.1 + ratio * 0.85);
      const step = 40.0;

      for (double x = 0; x <= size.width + step; x += step) {
        final normX = x / size.width;
        final wave1 = math.sin(normX * 3.5 + t + i * 0.35) * 38;
        final wave2 = math.cos(normX * 2.0 - t * 2 + i * 0.2) * 24;
        final y = baseY + wave1 + wave2;

        if (x == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _TopographicWavesPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.lineColor != lineColor;
}

class _AuroraHeaderPainter extends CustomPainter {
  final double progress;
  final Color accentColor;

  _AuroraHeaderPainter({
    required this.progress,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final t = progress * 2 * math.pi;
    final headerHeight = math.min(size.height * 0.45, 420.0);

    _drawRibbon(
      canvas: canvas,
      size: size,
      height: headerHeight,
      phase: t,
      amplitude: 45,
      color: accentColor.withValues(alpha: 0.14),
      blurSigma: 55,
    );

    _drawRibbon(
      canvas: canvas,
      size: size,
      height: headerHeight * 0.85,
      phase: -t + 1.5,
      amplitude: 35,
      color: HSLColor.fromColor(accentColor)
          .withHue((HSLColor.fromColor(accentColor).hue + 35) % 360)
          .toColor()
          .withValues(alpha: 0.10),
      blurSigma: 45,
    );
  }

  void _drawRibbon({
    required Canvas canvas,
    required Size size,
    required double height,
    required double phase,
    required double amplitude,
    required Color color,
    required double blurSigma,
  }) {
    final path = Path()..moveTo(0, 0);
    const step = 60.0;

    for (double x = 0; x <= size.width + step; x += step) {
      final normX = x / size.width;
      final wave = math.sin(normX * 4 + phase) * amplitude +
          math.cos(normX * 2.5 - phase) * (amplitude * 0.6);
      path.lineTo(x, height * 0.55 + wave);
    }

    path
      ..lineTo(size.width, 0)
      ..close();

    final paint = Paint()
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, blurSigma)
      ..shader = ui.Gradient.linear(
        const Offset(0, 0),
        Offset(0, height),
        [color, color.withValues(alpha: 0.0)],
      );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _AuroraHeaderPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.accentColor != accentColor;
}
