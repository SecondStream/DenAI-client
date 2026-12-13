import 'package:den_ai/models/models.dart';
import 'package:flutter/material.dart';

import 'novel_card.dart';

class NovelsListView extends StatelessWidget {
  final List<NovelPreview> novels;
  final void Function(NovelPreview novel)? onNovelTap;
  final void Function(NovelPreview novel)? onLocationsTap;
  final void Function(NovelPreview novel)? onEditTap;

  const NovelsListView({
    super.key,
    required this.novels,
    this.onNovelTap,
    this.onLocationsTap,
    this.onEditTap,
  });

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverLayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.crossAxisExtent;
              const spacing = 16.0;
              const minHorizontalCardWidth = 520.0;

              final isTwoColumns = width >= (minHorizontalCardWidth * 2 + spacing);

              if (isTwoColumns) {
                return SliverGrid.builder(
                  itemCount: novels.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: spacing,
                    crossAxisSpacing: spacing,
                    mainAxisExtent: 180,
                  ),
                  itemBuilder: (context, index) => _buildCard(novels[index]),
                );
              }

              return SliverList.separated(
                itemCount: novels.length,
                separatorBuilder: (_, __) => const SizedBox(height: spacing),
                itemBuilder: (context, index) => _buildCard(novels[index]),
              );
            },
          ),

        ),
      ],
    );
  }

  Widget _buildCard(NovelPreview novel) {
    return NovelCard(
      novel: novel,
      onTap: () => onNovelTap?.call(novel),
      onLocationsTap: () => onLocationsTap?.call(novel),
      onEditTap: () => onEditTap?.call(novel),
    );
  }
}
