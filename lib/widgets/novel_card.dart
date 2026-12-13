import 'dart:io';
import 'dart:math';

import 'package:den_ai/application/env.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/models/models.dart';
import 'package:den_ai/widgets/cropped_avatar.dart';
import 'package:flutter/material.dart';

class NovelCard extends StatelessWidget {
  final NovelPreview novel;

  final VoidCallback? onTap;
  final VoidCallback? onLocationsTap;
  final VoidCallback? onEditTap;
  final double horizontalBreakpoint;

  const NovelCard({
    super.key,
    required this.novel,
    this.onTap,
    this.onLocationsTap,
    this.onEditTap,
    this.horizontalBreakpoint = 520.0,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final surfaceColor = theme.colorScheme.surfaceContainer;
    final radius = BorderRadius.circular(16);
    final background = novel.getBackground(AppEnv.supportDir);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isHorizontal = constraints.maxWidth >= horizontalBreakpoint;

        return Material(
          color: surfaceColor,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.25)),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: isHorizontal
                ? _buildHorizontalCard(
                    context,
                    theme,
                    constraints.maxWidth,
                    surfaceColor,
                    background,
                  )
                : _buildVerticalCard(
                    context,
                    theme,
                    constraints.maxWidth,
                    surfaceColor,
                    background,
                  ),
          ),
        );
      },
    );
  }

  Widget _buildHorizontalCard(
    BuildContext context,
    ThemeData theme,
    double cardWidth,
    Color surfaceColor,
    String? bgPath,
  ) {
    const double cardHeight = 180.0;
    const double avatarSize = cardHeight;
    final avatar = novel.getAvatar(AppEnv.baseUrl);
    final iconSize = avatarSize * .4;

    return SizedBox(
      height: cardHeight,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (avatar != null)
            _buildAvatar(avatar, avatarSize)
          else
            SizedBox(
              width: avatarSize,
              height: avatarSize,
              child: Container(
                width: avatarSize,
                height: avatarSize,
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                child: Icon(Icons.photo_camera, size: iconSize, color: theme.hintColor),
              ),
            ),

          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (bgPath != null)
                  _HorizontalBackgroundArt(
                    image: FileImage(File(bgPath)),
                    surfaceColor: surfaceColor,
                  ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _TitleAndDescription(
                        title: novel.title,
                        description: novel.description,
                        descriptionMaxLines: 4,
                      ),
                      const Spacer(),
                      _ActionButtonsRow(onLocationsTap: onLocationsTap, onEditTap: onEditTap),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalCard(
    BuildContext context,
    ThemeData theme,
    double cardWidth,
    Color surfaceColor,
    String? bgPath,
  ) {
    const double topBannerHeight = 190.0;
    final double squareSize = cardWidth;
    final avatar = novel.getAvatar(AppEnv.baseUrl);
    final iconSize = min(topBannerHeight, cardWidth) * .4;

    return Stack(
      children: [
        if (bgPath != null)
          Positioned.fill(
            top: topBannerHeight,
            child: _VerticalBackgroundArt(
              image: FileImage(File(bgPath)),
              surfaceColor: surfaceColor,
            ),
          ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: topBannerHeight,
              width: cardWidth,
              child: avatar != null
                  ? ClipRect(
                      child: OverflowBox(
                        alignment: const Alignment(0, -0.35),
                        minWidth: squareSize,
                        maxWidth: squareSize,
                        minHeight: squareSize,
                        maxHeight: squareSize,
                        child: _buildAvatar(avatar, squareSize),
                      ),
                    )
                  : Container(
                      width: topBannerHeight,
                      height: cardWidth,
                      color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      child: Icon(Icons.photo_camera, size: iconSize, color: theme.hintColor),
                    ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _TitleAndDescription(
                    title: novel.title,
                    description: novel.description,
                    descriptionMaxLines: 4,
                  ),
                  const SizedBox(height: 16),
                  _ActionButtonsRow(onLocationsTap: onLocationsTap, onEditTap: onEditTap),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAvatar(String path, double size) {
    return CroppedAvatar(
      imageUrl: path,
      cropData: novel.getCropData(),
      size: size,
      isCircle: false,
    );
  }
}

class _TitleAndDescription extends StatelessWidget {
  final String title;
  final String description;
  final int descriptionMaxLines;

  const _TitleAndDescription({
    required this.title,
    required this.description,
    required this.descriptionMaxLines,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 6),
        Text(
          description,
          maxLines: descriptionMaxLines,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            height: 1.35,
          ),
        ),
      ],
    );
  }
}

class _ActionButtonsRow extends StatelessWidget {
  final VoidCallback? onLocationsTap;
  final VoidCallback? onEditTap;

  const _ActionButtonsRow({this.onLocationsTap, this.onEditTap});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final loc = AppLocalization.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        ElevatedButton(
          onPressed: onLocationsTap,
          style: FilledButton.styleFrom(
            visualDensity: VisualDensity.compact,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          ),
          child: Row(
            children: [
              Icon(Icons.place_outlined, size: 18),
              SizedBox(width: 2),
              Text(loc.locations),
            ],
          ),
        ),
        const SizedBox(width: 8),
        ElevatedButton(
          onPressed: onEditTap,
          style: IconButton.styleFrom(
            visualDensity: VisualDensity.compact,
            foregroundColor: colorScheme.onSurfaceVariant,
            padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
          ),
          child: const Icon(Icons.edit_outlined, size: 18),
        ),
      ],
    );
  }
}

class _HorizontalBackgroundArt extends StatelessWidget {
  final ImageProvider image;
  final Color surfaceColor;

  const _HorizontalBackgroundArt({required this.image, required this.surfaceColor});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Opacity(
            opacity: 0.32,
            child: Image(image: image, fit: BoxFit.cover, gaplessPlayback: true),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                stops: const [0.0, 0.55, 1.0],
                colors: [
                  surfaceColor,
                  surfaceColor.withValues(alpha: 0.72),
                  surfaceColor.withValues(alpha: 0.18),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _VerticalBackgroundArt extends StatelessWidget {
  final ImageProvider image;
  final Color surfaceColor;

  const _VerticalBackgroundArt({required this.image, required this.surfaceColor});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Opacity(
            opacity: 0.28,
            child: Image(image: image, fit: BoxFit.cover, gaplessPlayback: true),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.0, 0.55, 1.0],
                colors: [
                  surfaceColor,
                  surfaceColor.withValues(alpha: 0.78),
                  surfaceColor.withValues(alpha: 0.22),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
