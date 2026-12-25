import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:den_ai/consts/consts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class AppTopoBackground extends StatefulWidget {
  final double minWidthToShow;

  const AppTopoBackground({
    super.key,
    this.minWidthToShow = UIConsts.workspaceWidth + 100,
  });

  @override
  State<AppTopoBackground> createState() => _AppTopoBackgroundState();
}

class _AppTopoBackgroundState extends State<AppTopoBackground>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final Ticker _ticker;
  final ValueNotifier<double> _time = ValueNotifier(0.0);
  Duration _lastTick = Duration.zero;
  bool _isAppActive = true;
  bool _shouldRun = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    _ticker = createTicker((elapsed) {
      if (elapsed - _lastTick >= const Duration(milliseconds: 33)) {
        _lastTick = elapsed;
        _time.value = elapsed.inMilliseconds / 1000.0;
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _isAppActive = state == AppLifecycleState.resumed;
    _syncTickerState();
  }

  void _syncTickerState() {
    final active = _isAppActive && _shouldRun;
    if (active && !_ticker.isActive) {
      _lastTick = Duration.zero;
      _ticker.start();
    } else if (!active && _ticker.isActive) {
      _ticker.stop();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _ticker.dispose();
    _time.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bg = Theme.of(context).scaffoldBackgroundColor;
    final screenWidth = MediaQuery.sizeOf(context).width;
    _shouldRun = screenWidth > widget.minWidthToShow;
    _syncTickerState();

    if (!_shouldRun) {
      return ColoredBox(color: bg);
    }

    return ColoredBox(
      color: bg,
      child: CustomPaint(
        size: Size.infinite,
        painter: _VectorTopoPainter(
          timeNotifier: _time,
          lineColor: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}

class _VectorTopoPainter extends CustomPainter {
  final ValueNotifier<double> timeNotifier;
  final Color lineColor;

  _VectorTopoPainter({
    required this.timeNotifier,
    required this.lineColor,
  }) : super(repaint: timeNotifier);

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;

    final t = timeNotifier.value * 0.25;
    const lineCount = 16;
    const stepX = 36.0;

    // Горизонтальный градиент прозрачности (затухание к центру экрана) +
    // вертикальное затухание вниз, как было в шейдере
    final horizontalFade = ui.Gradient.linear(
      Offset.zero,
      Offset(size.width, 0),
      [
        lineColor.withValues(alpha: 0.14),
        lineColor.withValues(alpha: 0.025),
        lineColor.withValues(alpha: 0.025),
        lineColor.withValues(alpha: 0.14),
      ],
      const [0.0, 0.35, 0.65, 1.0],
    );

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..shader = horizontalFade;

    for (int i = 0; i < lineCount; i++) {
      final ratio = i / (lineCount - 1);
      // Плавное затухание к нижней части экрана
      final vFade = (1.0 - ratio).clamp(0.0, 1.0);
      if (vFade <= 0.02) continue;

      paint.color = lineColor.withValues(alpha: vFade);

      final path = Path();
      final baseY = size.height * (0.04 + ratio * 0.78);

      for (double x = 0; x <= size.width + stepX; x += stepX) {
        final nx = x / size.width;
        final w1 = math.sin(nx * 4.2 + t + i * 0.42) * 34.0;
        final w2 = math.cos(nx * 2.3 - t * 0.7 + i * 0.28) * 22.0;
        final w3 = math.sin(nx * 7.5 + t * 1.3 - i * 0.15) * 9.0;
        final y = baseY + w1 + w2 + w3;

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
  bool shouldRepaint(covariant _VectorTopoPainter oldDelegate) =>
      oldDelegate.lineColor != lineColor;
}
