import 'package:den_ai/extensions/navigation_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class ChoiceDialog extends StatelessWidget {
  final String title;
  final String message;
  final List<String> choices;
  const ChoiceDialog({
    super.key,
    required this.title,
    required this.message,
    required this.choices,
  });

  static Future<int?> open(
    BuildContext context,
    String title,
    String message,
    List<String> choices,
  ) {
    return showDialog(
      context: context,
      builder: (context) => ChoiceDialog(title: title, message: message, choices: choices),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AlertDialog(
      title: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Icon(Icons.eighteen_mp_outlined, color: theme.colorScheme.primary, size: 22),
          const SizedBox(width: 10),
          Expanded(child: Text(title, overflow: TextOverflow.ellipsis)),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 16),
        ],
      ),
      actionsPadding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
      actionsOverflowButtonSpacing: 8,
      actions: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 600),
          child: DialogActionsBar(
            spacing: 8,
            runSpacing: 8,
            stretchOnOverflow: false,
            children: [
              for (var i = 0; i < choices.length; ++i)
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: Colors.white,
                    minimumSize: Size(40, 40),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  ),
                  onPressed: () => context.pop(i),
                  child: Text(choices[i], style: TextStyle(fontWeight: FontWeight.bold)),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class DialogActionsBar extends MultiChildRenderObjectWidget {
  final double spacing;
  final double runSpacing;
  final bool stretchOnOverflow;

  const DialogActionsBar({
    super.key,
    required super.children,
    this.spacing = 8,
    this.runSpacing = 8,
    this.stretchOnOverflow = false,
  });

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderDialogActionsBar(
      spacing: spacing,
      runSpacing: runSpacing,
      stretchOnOverflow: stretchOnOverflow,
    );
  }

  @override
  void updateRenderObject(BuildContext context, RenderDialogActionsBar renderObject) {
    renderObject
      ..spacing = spacing
      ..runSpacing = runSpacing
      ..stretchOnOverflow = stretchOnOverflow;
  }
}

class _ActionsParentData extends ContainerBoxParentData<RenderBox> {}

class RenderDialogActionsBar extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _ActionsParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _ActionsParentData> {
  double spacing;
  double runSpacing;
  bool stretchOnOverflow;

  RenderDialogActionsBar({
    required this.spacing,
    required this.runSpacing,
    required this.stretchOnOverflow,
  });

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _ActionsParentData) {
      child.parentData = _ActionsParentData();
    }
  }

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    if (childCount == 0) return constraints.smallest;

    final maxWidth = constraints.maxWidth;
    double totalRowWidth = 0;
    double maxChildHeight = 0;
    double totalColumnHeight = 0;

    var child = firstChild;
    while (child != null) {
      final childSize = child.getDryLayout(BoxConstraints(maxWidth: maxWidth));
      totalRowWidth += childSize.width;
      if (childSize.height > maxChildHeight) maxChildHeight = childSize.height;
      totalColumnHeight += childSize.height;
      child = childAfter(child);
    }

    totalRowWidth += spacing * (childCount - 1);
    totalColumnHeight += runSpacing * (childCount - 1);

    if (totalRowWidth <= maxWidth) {
      return Size(constraints.hasBoundedWidth ? maxWidth : totalRowWidth, maxChildHeight);
    } else {
      return Size(
        constraints.hasBoundedWidth ? maxWidth : constraints.constrainWidth(maxWidth),
        totalColumnHeight,
      );
    }
  }

  @override
  void performLayout() {
    if (childCount == 0) {
      size = constraints.smallest;
      return;
    }

    final maxWidth = constraints.maxWidth;
    double totalRowWidth = 0;
    double maxChildWidth = 0;
    double maxChildHeight = 0;

    var child = firstChild;
    while (child != null) {
      child.layout(BoxConstraints(maxWidth: maxWidth), parentUsesSize: true);
      totalRowWidth += child.size.width;
      if (child.size.width > maxChildWidth) maxChildWidth = child.size.width;
      if (child.size.height > maxChildHeight) maxChildHeight = child.size.height;
      child = childAfter(child);
    }
    totalRowWidth += spacing * (childCount - 1);

    if (totalRowWidth <= maxWidth) {
      final actualWidth = constraints.hasBoundedWidth ? maxWidth : totalRowWidth;
      double dx = actualWidth - totalRowWidth;
      child = firstChild;
      while (child != null) {
        final parentData = child.parentData as _ActionsParentData;
        final dy = (maxChildHeight - child.size.height) / 2;
        parentData.offset = Offset(dx, dy);
        dx += child.size.width + spacing;
        child = childAfter(child);
      }
      size = Size(actualWidth, maxChildHeight);
    } else {
      final targetWidth = (stretchOnOverflow && maxWidth.isFinite) ? maxWidth : maxChildWidth;
      final actualWidth = constraints.hasBoundedWidth ? maxWidth : targetWidth;
      final dx = actualWidth - targetWidth;
      double dy = 0;

      child = firstChild;
      while (child != null) {
        child.layout(BoxConstraints.tightFor(width: targetWidth), parentUsesSize: true);
        final parentData = child.parentData as _ActionsParentData;
        parentData.offset = Offset(dx, dy);
        dy += child.size.height + runSpacing;
        child = childAfter(child);
      }
      size = Size(actualWidth, dy - runSpacing);
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    defaultPaint(context, offset);
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    return defaultHitTestChildren(result, position: position);
  }

  @override
  double computeMinIntrinsicWidth(double height) {
    if (childCount == 0) return 0;
    double maxChildWidth = 0;
    var child = firstChild;
    while (child != null) {
      final w = child.getMinIntrinsicWidth(height);
      if (w > maxChildWidth) maxChildWidth = w;
      child = childAfter(child);
    }
    return maxChildWidth;
  }

  @override
  double computeMaxIntrinsicWidth(double height) {
    if (childCount == 0) return 0;
    double totalWidth = 0;
    var child = firstChild;
    while (child != null) {
      totalWidth += child.getMaxIntrinsicWidth(height);
      child = childAfter(child);
    }
    return totalWidth + spacing * (childCount - 1);
  }
}
