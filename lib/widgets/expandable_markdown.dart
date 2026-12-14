import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/widgets/size_observer.dart';
import 'package:flutter/material.dart';
import 'package:gpt_markdown/gpt_markdown.dart';

class ExpandableMarkdown extends StatefulWidget {
  final String text;
  final double limitHeight;

  const ExpandableMarkdown({super.key, required this.text, this.limitHeight = 75.0});

  @override
  State<ExpandableMarkdown> createState() => _ExpandableMarkdownState();
}

class _ExpandableMarkdownState extends State<ExpandableMarkdown> {
  bool _isExpanded = false;
  bool _isOverflowing = false;
  double _realHeight = 0.0;
  bool _gradientVisible = true;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalization.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final container = _buildAnimatedContainer(context, constraints);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_gradientVisible) _buildGradient(context, container) else container,
            if (_isOverflowing)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: TextButton.icon(
                  onPressed: () {
                    setState(() {
                      _isExpanded = !_isExpanded;
                    });

                    if (!_isExpanded) {
                      Scrollable.ensureVisible(
                        context,
                        duration: const Duration(milliseconds: 250),
                        alignment: 0.0,
                      );
                    }
                  },
                  icon: Icon(_isExpanded ? Icons.expand_less : Icons.expand_more),
                  label: Text(_isExpanded ? loc.foldDefinition : loc.expandDefinition),
                ),
              )
            else
            SizedBox(height: 40)
          ],
        );
      },
    );
  }

  Widget _buildGradient(BuildContext context, Widget child) {
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (Rect bounds) {
        return LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white,
            Colors.white,
            Colors.transparent,
          ],
          stops: const [0.0, 0.90, 1.0],
        ).createShader(bounds);
      },
      child: child,
    );
  }

  Widget _buildAnimatedContainer(BuildContext context, BoxConstraints constraints) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      height: _isExpanded ? _realHeight : widget.limitHeight,
      width: constraints.maxWidth,
      decoration: const BoxDecoration(),
      onEnd: () => setState(() => _gradientVisible = !_isExpanded),
      clipBehavior: Clip.hardEdge,
      child: OverflowBox(
        minWidth: constraints.maxWidth,
        maxWidth: constraints.maxWidth,
        minHeight: 0.0,
        maxHeight: double.infinity,
        alignment: Alignment.topLeft,

        child: SizeObserver(
          onSizeChanged: (realSize) {
            if (_realHeight != realSize.height) {
              setState(() {
                _realHeight = realSize.height;
                _isOverflowing = realSize.height > widget.limitHeight;
              });
            }
          },
          child: SelectionArea(child: GptMarkdown(widget.text)),
        ),
      ),
    );
  }
}
