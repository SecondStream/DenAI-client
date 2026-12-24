import 'package:den_ai/extensions/responsive_context.dart';
import 'package:den_ai/models/models.dart';
import 'package:den_ai/models/novel_location.dart';
import 'package:den_ai/screens/novel_screen.dart';
import 'package:den_ai/widgets/persona_avatar.dart';
import 'package:flutter/material.dart';

class LocationTransitionBanner extends StatelessWidget {
  final NovelTransitionViewData transition;

  const LocationTransitionBanner({super.key, required this.transition});

  @override
  Widget build(BuildContext context) {
    final isDesktop = context.isDesktop;
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _LocationBadge(location: transition.from, isTarget: false, isDesktop: isDesktop),
          Padding(
            padding: EdgeInsets.symmetric(vertical: isDesktop ? 40 : 22, horizontal: isDesktop ? 20 : 10),
            child: _AnimatedTransitionArrow(),
          ),
          _LocationBadge(location: transition.to, isTarget: true, isDesktop: isDesktop),
        ],
      ),
    );
  }
}

class _LocationBadge extends StatelessWidget {
  final NovelLocation location;
  final bool isTarget;
  final bool isDesktop;

  const _LocationBadge({required this.location, required this.isTarget, required this.isDesktop});

  @override
  Widget build(BuildContext context) {
    final borderColor = isTarget
        ? const Color(0xFF7C8CFF).withValues(alpha: 0.7)
        : Colors.white.withValues(alpha: 0.15);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: isDesktop ? 100 : 64,
          height: isDesktop ? 100 : 64,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: const Color(0xFF1E2028),
            boxShadow: isTarget
                ? [
                    BoxShadow(
                      color: const Color(0xFF7C8CFF).withValues(alpha: 0.2),
                      blurRadius: 12,
                      spreadRadius: 1,
                    ),
                  ]
                : null,
          ),
          foregroundDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderColor, width: isTarget ? 1.5 : 1),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: PersonaAvatar(location, isCircle: false, size: isDesktop ? 100 : 64),
          ),
        ),
        const SizedBox(height: 8),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: isDesktop ? 120 : 90),
          child: Text(
            location.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              height: 1.2,
              fontWeight: isTarget ? FontWeight.w600 : FontWeight.w400,
              color: isTarget
                  ? Colors.white.withValues(alpha: 0.95)
                  : Colors.white.withValues(alpha: 0.65),
            ),
          ),
        ),
      ],
    );
  }
}

class _AnimatedTransitionArrow extends StatefulWidget {
  const _AnimatedTransitionArrow();

  @override
  State<_AnimatedTransitionArrow> createState() => _AnimatedTransitionArrowState();
}

class _AnimatedTransitionArrowState extends State<_AnimatedTransitionArrow>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))
      ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (index) {
            final phase = (_controller.value - index * 0.2) % 1.0;
            final wave = (1 - (phase * 2 - 1).abs()).clamp(0.0, 1.0);

            return Transform.translate(
              offset: Offset(wave * 3, 0),
              child: Opacity(
                opacity: 0.25 + wave * 0.75,
                child: const Icon(Icons.chevron_right_rounded, color: Color(0xFF9AA5FF), size: 24),
              ),
            );
          }),
        );
      },
    );
  }
}
