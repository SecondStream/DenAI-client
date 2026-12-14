import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class SizeObserver extends SingleChildRenderObjectWidget {
  final ValueChanged<Size> onSizeChanged;

  const SizeObserver({
    super.key,
    required Widget super.child,
    required this.onSizeChanged,
  });

  @override
  RenderObject createRenderObject(BuildContext context) {
    return SizeRenderObject(onSizeChanged);
  }

  @override
  void updateRenderObject(BuildContext context, SizeRenderObject renderObject) {
    renderObject.onSizeChanged = onSizeChanged;
  }
}

class SizeRenderObject extends RenderProxyBox {
  ValueChanged<Size> onSizeChanged;
  Size? _oldSize;

  SizeRenderObject(this.onSizeChanged);

  @override
  void performLayout() {
    super.performLayout();

    final newSize = child?.size;
    if (newSize != null && newSize != _oldSize) {
      _oldSize = newSize;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        onSizeChanged(newSize);
      });
    }
  }
}
