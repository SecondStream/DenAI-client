import 'dart:ui' as ui;
import 'package:den_ai/consts/consts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class ShaderTopoBackground extends StatefulWidget {
  final double minWidthToShow;

  const ShaderTopoBackground({
    super.key,
    this.minWidthToShow = UIConsts.workspaceWidth,
  });

  @override
  State<ShaderTopoBackground> createState() => _ShaderTopoBackgroundState();
}

class _ShaderTopoBackgroundState extends State<ShaderTopoBackground>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  static ui.FragmentProgram? _cachedProgram;

  ui.FragmentProgram? _program;
  late final Ticker _ticker;
  final ValueNotifier<double> _time = ValueNotifier(0.0);
  Duration _lastTick = Duration.zero;
  bool _isAppActive = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    if (_cachedProgram != null) {
      _program = _cachedProgram;
    } else {
      ui.FragmentProgram.fromAsset('shaders/topo_bg.frag').then((program) {
        _cachedProgram = program;
        if (mounted) setState(() => _program = program);
      });
    }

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

  bool _shouldRun = false;

  void _syncTickerState() {
    final active = _isAppActive && _shouldRun && _program != null;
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

    if (!_shouldRun || _program == null) {
      return ColoredBox(color: bg);
    }

    return CustomPaint(
      size: Size.infinite,
      isComplex: true,
      painter: _ShaderPainter(
        shader: _program!.fragmentShader(),
        timeNotifier: _time,
        bgColor: bg,
        lineColor: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}

class _ShaderPainter extends CustomPainter {
  final ui.FragmentShader shader;
  final ValueNotifier<double> timeNotifier;
  final Color bgColor;
  final Color lineColor;

  _ShaderPainter({
    required this.shader,
    required this.timeNotifier,
    required this.bgColor,
    required this.lineColor,
  }) : super(repaint: timeNotifier);

  @override
  void paint(Canvas canvas, Size size) {
    shader
      ..setFloat(0, size.width)
      ..setFloat(1, size.height)
      ..setFloat(2, timeNotifier.value)
      ..setFloat(3, bgColor.r)
      ..setFloat(4, bgColor.g)
      ..setFloat(5, bgColor.b)
      ..setFloat(6, lineColor.r)
      ..setFloat(7, lineColor.g)
      ..setFloat(8, lineColor.b);

    canvas.drawRect(Offset.zero & size, Paint()..shader = shader);
  }

  @override
  bool shouldRepaint(covariant _ShaderPainter oldDelegate) =>
      oldDelegate.bgColor != bgColor || oldDelegate.lineColor != lineColor;
}