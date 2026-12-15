import 'package:den_ai/application/env.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/extensions/responsive_context.dart';
import 'package:den_ai/models/char.dart';
import 'package:den_ai/models/message.dart';
import 'package:den_ai/screens/chat_screen.dart';
import 'package:den_ai/widgets/local_r_image.dart';
import 'package:den_ai/widgets/persona_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gpt_markdown/gpt_markdown.dart';
import 'package:path/path.dart' as p;
import 'package:url_launcher/url_launcher.dart';

import 'message_bubble.dart';

class NovelBottomHud extends StatelessWidget {
  final CharPreview? character;
  final MessageView? message;
  final int currentSwipeIndex;
  final int totalSwipes;
  final bool isGenerating;
  final bool isAutoPlay;
  final bool isShowInput;
  final bool isShowAvatar;
  final TextEditingController textController;

  final VoidCallback? onPrevSwipe;
  final VoidCallback? onNextSwipe;
  final VoidCallback? onRegenerate;
  final VoidCallback? onEditMessage;
  final VoidCallback? onToggleAutoPlay;
  final VoidCallback? onContinue;
  final VoidCallback onSend;

  const NovelBottomHud({
    super.key,
    this.character,
    required this.message,
    this.currentSwipeIndex = 0,
    this.totalSwipes = 1,
    this.isGenerating = false,
    this.isAutoPlay = false,
    this.isShowInput = true,
    this.isShowAvatar = false,
    required this.textController,
    this.onPrevSwipe,
    this.onNextSwipe,
    this.onRegenerate,
    this.onEditMessage,
    this.onToggleAutoPlay,
    this.onContinue,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalization.of(context);
    final isDesktop = context.isDesktop;
    final bubbleColor = theme.colorScheme.surface.withValues(alpha: 0.95);
    final inputBgColor = theme.appBarTheme.backgroundColor ?? theme.colorScheme.surfaceContainer;
    final btnBgColor = theme.colorScheme.surfaceContainerHighest;
    final char = character;
    final name = char?.titleName;
    final showPortrait = isShowAvatar && char != null;

    final double portraitSize = isDesktop ? 314 : 164.0;
    final double badgeHeight = isDesktop ? 30.0 : 40.0;
    const double overlap = 10.0;
    final double bubbleTopOffset = showPortrait ? (portraitSize - overlap) : 14.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                top: bubbleTopOffset,
                bottom: 14,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
                  decoration: BoxDecoration(
                    color: bubbleColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: theme.colorScheme.outlineVariant.withValues(alpha: 0.2),
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: GptMarkdown(
                      message?.content ?? '',
                      useDollarSignsForLatex: true,
                      style: const TextStyle(color: Colors.white, fontSize: 15, height: 1.4),
                      inlinePatterns: [ItalicPattern()],
                      imageBuilder: (context, imageUrl, width, height) => LocalRoundedImage(
                        imagePath: imageUrl.startsWith('http')
                            ? imageUrl
                            : p.join(AppEnv.baseUrl, imageUrl),
                        width: width,
                        height: height,
                      ),
                      onLinkTap: (url, title) => launchUrl(Uri.parse(url)),
                    ),
                  ),
                ),
              ),

              // 2. Крупный портрет персонажа на верхней левой грани бабла (и ПК, и мобилка)
              if (showPortrait)
                Positioned(
                  top: isDesktop ? 5 : 9,
                  left: 16,
                  child: _CharacterPortraitCard(
                    character: char,
                    size: portraitSize,
                  ),
                ),

              if (name != null && name.isNotEmpty)
                Positioned(
                  top: showPortrait
                      ? (bubbleTopOffset - badgeHeight / 2)
                      : (isDesktop ? 0 : -5),
                  left: showPortrait ? (portraitSize + 24) : 14,
                  right: 14,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      height: badgeHeight,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: btnBgColor,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

              // 4. Нижний ряд кнопок управления свайпами
              Positioned(
                bottom: isDesktop ? 0 : -5,
                right: 14,
                left: 14,
                child: _SwipeControlsRow(
                  isDesktop: isDesktop,
                  current: currentSwipeIndex + 1,
                  total: totalSwipes,
                  isGenerating: isGenerating,
                  isAutoPlay: isAutoPlay,
                  btnBgColor: btnBgColor,
                  onPrev: onPrevSwipe,
                  onNext: onNextSwipe,
                  onRegenerate: onRegenerate,
                  onEdit: onEditMessage,
                  onToggleAuto: onToggleAutoPlay,
                  onContinue: onContinue,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 8),

        // 5. Поле ввода
        if (isShowInput)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: inputBgColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.25)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Shortcuts(
                    shortcuts: <ShortcutActivator, Intent>{
                      const SingleActivator(
                        LogicalKeyboardKey.enter,
                        shift: false,
                        control: false,
                        alt: false,
                      ): const SendMessageIntent(),
                    },
                    child: Actions(
                      actions: <Type, Action<Intent>>{
                        SendMessageIntent: CallbackAction<SendMessageIntent>(
                          onInvoke: (SendMessageIntent intent) {
                            if (!isGenerating) onSend();
                            return null;
                          },
                        ),
                      },
                      child: TextField(
                        keyboardType: TextInputType.multiline,
                        controller: textController,
                        minLines: 1,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: isGenerating ? loc.characterTyping : loc.writeSomething,
                          fillColor: theme.cardColor,
                          filled: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(isDesktop ? 20 : 12)),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: isDesktop
                              ? const EdgeInsets.symmetric(horizontal: 12, vertical: 6)
                              : const EdgeInsets.all(6),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  onPressed: isGenerating ? null : onSend,
                  icon: isGenerating
                      ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                      : const Icon(Icons.send_rounded, size: 18),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _CharacterPortraitCard extends StatelessWidget {
  final CharPreview character;
  final double size;

  const _CharacterPortraitCard({
    required this.character,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
        color: theme.colorScheme.primary.withValues(alpha: 0.45),
        width: 1.5,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.45),
          blurRadius: 10,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: ClipRRect(
    borderRadius: BorderRadius.circular(12.5),
    child: PersonaAvatar(
    character,
    size: size,
    isCircle: false,
    ),
    ),
    );
  }
}

class _SwipeControlsRow extends StatelessWidget {
  final int current;
  final int total;
  final bool isGenerating;
  final bool isAutoPlay;
  final bool isDesktop;
  final Color btnBgColor;
  final VoidCallback? onPrev;
  final VoidCallback? onNext;
  final VoidCallback? onRegenerate;
  final VoidCallback? onEdit;
  final VoidCallback? onToggleAuto;
  final VoidCallback? onContinue;

  const _SwipeControlsRow({
    required this.current,
    required this.total,
    required this.isGenerating,
    required this.isAutoPlay,
    required this.isDesktop,
    required this.btnBgColor,
    this.onPrev,
    this.onNext,
    this.onRegenerate,
    this.onEdit,
    this.onToggleAuto,
    this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final iconColor = theme.colorScheme.onSurfaceVariant;

    final double btnSize = isDesktop ? 30.0 : 38.0;
    final double arrowWidth = isDesktop ? 26.0 : 36.0;
    final double iconSize = isDesktop ? 17.0 : 20.0;
    final double gap = isDesktop ? 6.0 : 8.0;

    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: btnSize,
              decoration: BoxDecoration(
                color: btnBgColor,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.25)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _miniBtn(
                    Icons.arrow_left_rounded,
                    isGenerating || current <= 1 ? null : onPrev,
                    iconColor,
                    width: arrowWidth,
                    height: btnSize,
                    iconSize: iconSize + 2,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Text(
                      '$current / $total',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: iconColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  _miniBtn(
                    Icons.arrow_right_rounded,
                    isGenerating || current >= total ? null : onNext,
                    iconColor,
                    width: arrowWidth,
                    height: btnSize,
                    iconSize: iconSize + 2,
                  ),
                ],
              ),
            ),
            SizedBox(width: gap),
            _squareAction(
              Icons.refresh_rounded,
              isGenerating ? null : onRegenerate,
              btnBgColor,
              iconColor,
              size: btnSize,
              iconSize: iconSize,
              borderColor: theme.colorScheme.outlineVariant.withValues(alpha: 0.25),
            ),
            SizedBox(width: gap),
            _squareAction(
              Icons.edit_outlined,
              isGenerating ? null : onEdit,
              btnBgColor,
              iconColor,
              size: btnSize,
              iconSize: iconSize,
              borderColor: theme.colorScheme.outlineVariant.withValues(alpha: 0.25),
            ),
          ],
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(width: gap + 2),
            _squareAction(
              Icons.hdr_auto_rounded,
              onToggleAuto,
              isAutoPlay ? theme.colorScheme.primary.withValues(alpha: 0.25) : btnBgColor,
              isAutoPlay ? theme.colorScheme.primary : iconColor,
              size: btnSize,
              iconSize: iconSize,
              borderColor: isAutoPlay
                  ? theme.colorScheme.primary.withValues(alpha: 0.5)
                  : theme.colorScheme.outlineVariant.withValues(alpha: 0.25),
            ),
            SizedBox(width: gap),
            _squareAction(
              Icons.play_arrow_rounded,
              isGenerating ? null : onContinue,
              btnBgColor,
              iconColor,
              size: btnSize,
              iconSize: iconSize,
              borderColor: theme.colorScheme.outlineVariant.withValues(alpha: 0.25),
            ),
          ],
        ),
      ],
    );
  }

  Widget _miniBtn(
    IconData icon,
    VoidCallback? onTap,
    Color color, {
    required double width,
    required double height,
    required double iconSize,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: width,
        height: height,
        child: Icon(
          icon,
          size: iconSize,
          color: onTap == null ? color.withValues(alpha: 0.3) : color,
        ),
      ),
    );
  }

  Widget _squareAction(
    IconData icon,
    VoidCallback? onTap,
    Color bg,
    Color color, {
    required double size,
    required double iconSize,
    required Color borderColor,
  }) {
    return Material(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: borderColor),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: SizedBox(
          width: size,
          height: size,
          child: Icon(
            icon,
            size: iconSize,
            color: onTap == null ? color.withValues(alpha: 0.3) : color,
          ),
        ),
      ),
    );
  }
}
