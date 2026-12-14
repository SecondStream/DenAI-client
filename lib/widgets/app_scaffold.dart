import 'dart:ui' as ui;

import 'package:den_ai/consts/consts.dart';
import 'package:den_ai/widgets/shader_background.dart';
import 'package:flutter/material.dart';

class AppScaffold extends StatefulWidget {
  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? drawer;
  final Widget? endDrawer;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final double maxWidth;
  final bool showAnimatedBackground;
  final ImageProvider? backgroundImage;
  final double backgroundBlurSigma;
  final double backgroundImageOpacity;
  final Duration backgroundFadeDuration;
  final bool extendBodyBehindAppBar;

  const AppScaffold({
    super.key,
    this.appBar,
    required this.body,
    this.drawer,
    this.endDrawer,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.maxWidth = UIConsts.workspaceWidth,
    this.showAnimatedBackground = true,
    this.backgroundImage,
    this.backgroundBlurSigma = 4.0,
    this.backgroundImageOpacity = 1,
    this.extendBodyBehindAppBar = false,
    this.backgroundFadeDuration = const Duration(milliseconds: 500),
  });

  @override
  State<AppScaffold> createState() => _AppScaffoldState();
}

class _AppScaffoldState extends State<AppScaffold> {
  bool _hadImageBefore = false;

  @override
  Widget build(BuildContext context) {
    final bgColor = Theme.of(context).scaffoldBackgroundColor;
    final effectiveDuration = (widget.backgroundImage != null && !_hadImageBefore)
        ? Duration.zero
        : widget.backgroundFadeDuration;

    if (widget.backgroundImage != null && !_hadImageBefore) {
      _hadImageBefore = true;
    }

    return Stack(
      children: [
        Positioned.fill(
          child: ColoredBox(color: bgColor),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: RepaintBoundary(
              child: AnimatedSwitcher(
                duration: effectiveDuration,
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                layoutBuilder: (currentChild, previousChildren) {
                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      ...previousChildren,
                      if (currentChild != null) currentChild,
                    ],
                  );
                },
                child: _buildBackgroundLayer(),
              ),
            ),
          ),
        ),
        Scaffold(
          extendBodyBehindAppBar: widget.extendBodyBehindAppBar,
          backgroundColor: Colors.transparent,
          appBar: widget.appBar,
          drawer: widget.drawer,
          endDrawer: widget.endDrawer,
          floatingActionButton: widget.floatingActionButton,
          bottomNavigationBar: widget.bottomNavigationBar,
          body: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: widget.maxWidth),
              child: widget.body,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBackgroundLayer() {
    if (widget.backgroundImage != null) {
      return ClipRect(
        key: ValueKey(widget.backgroundImage),
        child: Opacity(
          opacity: widget.backgroundImageOpacity,
          child: ImageFiltered(
            imageFilter: ui.ImageFilter.blur(
              sigmaX: widget.backgroundBlurSigma,
              sigmaY: widget.backgroundBlurSigma,
              tileMode: TileMode.mirror,
            ),
            child: Image(
              image: widget.backgroundImage!,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
              gaplessPlayback: true,
            ),
          ),
        ),
      );
    }

    if (widget.showAnimatedBackground) {
      return const ShaderTopoBackground(
        key: ValueKey('shader_topo_bg'),
      );
    }

    return const SizedBox.shrink(key: ValueKey('empty_bg'));
  }
}
