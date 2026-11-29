import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/blocs/model_download/model_download_cubit.dart';
import 'package:den_ai/tools/file_tool.dart';
import 'package:flutter/material.dart';

class DownloadProgress extends StatelessWidget {
  final DownloadStage stage;
  final FileModelType? type;
  final double progress;

  const DownloadProgress(this.stage, this.type, this.progress, {super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalization.of(context);

    final isExtracting = stage == DownloadStage.extracting;
    final percent = (progress * 100).clamp(0, 100).toInt();

    final cardColor = theme.colorScheme.surfaceContainerHighest;
    final accentColor = theme.colorScheme.primary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(strokeWidth: 2, color: accentColor),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        isExtracting
                            ? type == FileModelType.tts
                                  ? loc.extractingModelsTTS
                                  : loc.extractingModelsSTT
                            : type == FileModelType.tts
                            ? loc.loadingModelsTTS
                            : loc.loadingModelsSTT,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: theme.hintColor,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (!isExtracting)
                Text(
                  '$percent%',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: accentColor),
                ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: isExtracting
                ? LinearProgressIndicator(
                    minHeight: 6,
                    backgroundColor: Colors.black26,
                    valueColor: AlwaysStoppedAnimation<Color>(accentColor),
                  )
                : TweenAnimationBuilder<double>(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOut,
                    tween: Tween<double>(begin: 0, end: progress),
                    builder: (context, value, _) {
                      return LinearProgressIndicator(
                        value: value,
                        minHeight: 6,
                        backgroundColor: Colors.black26,
                        valueColor: AlwaysStoppedAnimation<Color>(accentColor),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
