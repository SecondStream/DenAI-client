import 'dart:io';

import 'package:den_ai/application/env.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/blocs/novel/novel_bloc.dart';
import 'package:den_ai/extensions/responsive_context.dart';
import 'package:den_ai/models/char.dart';
import 'package:den_ai/models/message.dart';
import 'package:den_ai/screens/chat_screen.dart';
import 'package:den_ai/screens/novel_screen.dart';
import 'package:den_ai/services/tts_player_service.dart';
import 'package:den_ai/widgets/local_r_image.dart';
import 'package:den_ai/widgets/persona_avatar.dart';
import 'package:den_ai/widgets/status.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gpt_markdown/gpt_markdown.dart';
import 'package:path/path.dart' as p;
import 'package:url_launcher/url_launcher.dart';

import 'location_transition_banner.dart';
import 'message_bubble.dart';

class NovelBottomHud extends StatelessWidget {
  final CharPreview? character;
  final MessageView? message;
  final int currentSwipeIndex;
  final DateTime? lockMessageDate;
  final TTSPlayerService? player;
  final int totalSwipes;
  final bool isGenerating;
  final bool isRecording;
  final bool isAutoPlay;
  final bool isShowInput;
  final bool isShowAvatar;
  final bool isCharacterThinking;
  final bool chatAvailable;
  final bool isRegenerationActive;
  final TextEditingController textController;
  final NovelTransitionViewData? transition;
  final File? imageFile;

  final ValueChanged<int>? onPrevSwipe;
  final ValueChanged<int>? onNextSwipe;
  final ValueChanged<int>? onRegenerate;
  final VoidCallback? onEditMessage;
  final VoidCallback? onPickImage;
  final VoidCallback? onResetImage;
  final VoidCallback onSend;
  final VoidCallback? onRecord;
  final Function(int messageId)? onPlayTTS;

  const NovelBottomHud({
    super.key,
    this.character,
    required this.message,
    required this.lockMessageDate,
    required this.player,
    this.currentSwipeIndex = 0,
    this.totalSwipes = 1,
    this.isGenerating = false,
    this.isRecording = false,
    this.isAutoPlay = false,
    this.isShowInput = true,
    this.isShowAvatar = false,
    this.chatAvailable = false,
    this.isCharacterThinking = false,
    this.isRegenerationActive = false,
    this.imageFile,
    required this.textController,
    this.transition,
    this.onPrevSwipe,
    this.onNextSwipe,
    this.onRegenerate,
    this.onEditMessage,
    this.onPickImage,
    this.onResetImage,
    this.onPlayTTS,
    required this.onSend,
    required this.onRecord,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalization.of(context);
    final status = AppStatus.of(context);
    final isDesktop = context.isDesktop;
    final bubbleColor = theme.colorScheme.surface.withValues(alpha: 0.95);
    final inputBgColor = theme.appBarTheme.backgroundColor ?? theme.colorScheme.surfaceContainer;
    final btnBgColor = theme.colorScheme.surfaceContainerHighest;
    final char = character;
    final name = char?.name;
    final showPortrait = isShowAvatar && char != null;

    final double portraitSize = isDesktop ? 314 : 164.0;
    final double badgeHeight = isDesktop ? 30.0 : 40.0;
    const double overlap = 10.0;
    final double bubbleTopOffset = showPortrait ? (portraitSize - overlap) : 14.0;
    final actionsAvailable = chatAvailable && !isGenerating && transition == null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: SafeArea(
            top: false,
            bottom: !isShowInput,
            child: Padding(
              padding: EdgeInsetsGeometry.only(
                left: isDesktop ? 0 : 12,
                right: isDesktop ? 0 : 12,
                bottom: isDesktop ? 0 : 12,
              ),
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
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        child: transition != null
                            ? LocationTransitionBanner(
                                key: const ValueKey('transition'),
                                transition: transition!,
                              )
                            : Container(
                                alignment: Alignment.topLeft,
                                child: SingleChildScrollView(
                                  child: SelectionArea(
                                    child: Opacity(
                                      opacity: isCharacterThinking ? .5 : 1,
                                      child: GptMarkdown(
                                        message?.content ?? '',
                                        useDollarSignsForLatex: true,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 15,
                                          height: 1.4,
                                        ),
                                        inlinePatterns: [ItalicPattern()],
                                        imageBuilder: (context, imageUrl, width, height) =>
                                            LocalRoundedImage(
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
                              ),
                      ),
                    ),
                  ),

                  if (isCharacterThinking)
                    Positioned.fill(
                      top: bubbleTopOffset,
                      bottom: 14,
                      child: const IgnorePointer(child: Center(child: CircularProgressIndicator())),
                    ),

                  if (showPortrait)
                    Positioned(
                      top: isDesktop ? 5 : 9,
                      left: 14,
                      child: AnimatedOpacity(
                        opacity: transition == null ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 250),
                        child: _CharacterPortraitCard(
                          character: char,
                          size: portraitSize,
                          isThinking: isCharacterThinking,
                        ),
                      ),
                    ),

                  if (name != null &&
                      name.isNotEmpty &&
                      (char != null && char.type != CharType.novelNarrator) &&
                      transition == null)
                    Positioned(
                      top: showPortrait
                          ? (bubbleTopOffset - badgeHeight / 2)
                          : (isDesktop ? 0 : -5),
                      left: showPortrait ? (portraitSize + 20) : 14,
                      right: isDesktop ? 80 : 76,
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

                  Positioned(
                    top: showPortrait ? bubbleTopOffset - 15 : 0,
                    right: 14,
                    child: ValueListenableBuilder<int>(
                      valueListenable: context.read<NovelBloc>().backgroundTasksCount,
                      builder: (context, count, _) {
                        if (count <= 0) return const SizedBox.shrink();
                        return Container(
                          height: 30,
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            color: Theme.of(
                              context,
                            ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.35),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                width: 10,
                                height: 10,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Icon(Icons.save_outlined, size: isDesktop ? 22 : 18),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  if (message != null && transition == null)
                    Positioned(
                      bottom: isDesktop ? 0 : -5,
                      right: 14,
                      left: 14,
                      child: _SwipeControlsRow(
                        isDesktop: isDesktop,
                        message: message!,
                        player: player,
                        isGenerating: isGenerating,
                        showControlButtons:
                            !isGenerating &&
                            (lockMessageDate == null ||
                                !message!.createdAt.isBefore(lockMessageDate!)),
                        isAutoPlay: isAutoPlay,
                        isRegenerationActive: isRegenerationActive,
                        btnBgColor: btnBgColor,
                        onPrev: onPrevSwipe != null ? () => onPrevSwipe!(message!.id) : null,
                        onNext: onNextSwipe != null ? () => onNextSwipe!(message!.id) : null,
                        onRegenerate: onRegenerate != null
                            ? () => onRegenerate!(message!.id)
                            : null,
                        onEdit: onEditMessage,
                        onPlayTTS: onPlayTTS,
                      ),
                    ),

                  if (isShowInput && imageFile != null)
                    Positioned(
                      bottom: 0,
                      right: isDesktop ? null : -6,
                      left: isDesktop ? -10 : null,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            height: 110,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.25),
                                  blurRadius: 3,
                                  spreadRadius: 3,
                                  offset: const Offset(1, -1),
                                ),
                              ],
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Image.file(imageFile!, fit: BoxFit.contain),
                          ),

                          Positioned(
                            top: isDesktop ? -6 : -10,
                            right: isDesktop ? -6 : null,
                            left: isDesktop ? null : -10,
                            child: InkWell(
                              onTap: onResetImage,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.black87.withValues(alpha: .5),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.close,
                                  size: isDesktop ? 12 : 20,
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),

        if (isDesktop) const SizedBox(height: 8),

        if (isShowInput)
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: isDesktop ? 14 : 0,
              vertical: isDesktop ? 12 : 10,
            ),
            decoration: isDesktop
                ? BoxDecoration(
                    color: inputBgColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: theme.colorScheme.outlineVariant.withValues(alpha: 0.25),
                    ),
                  )
                : null,
            color: isDesktop ? null : inputBgColor,
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  IconButton(
                    tooltip: !actionsAvailable || isRecording
                        ? loc.empty
                        : (status.visionAvailable ? loc.attachImage : loc.visionUnavailable),
                    icon: Icon(Icons.attach_file, color: theme.hintColor, size: 22),
                    onPressed: !actionsAvailable || isRecording || !status.visionAvailable
                        ? null
                        : onPickImage,
                  ),
                  SizedBox(width: isDesktop ? 8 : 2),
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
                              if (actionsAvailable) onSend();
                              return null;
                            },
                          ),
                        },
                        child: TextField(
                          enabled: actionsAvailable && !isRecording,
                          keyboardType: TextInputType.multiline,
                          controller: textController,
                          minLines: 1,
                          maxLines: 3,
                          decoration: InputDecoration(
                            hintText: !chatAvailable
                                ? loc.chatUnavailable
                                : transition == null
                                ? (isRecording
                                      ? loc.recordingProcess
                                      : (isGenerating ? loc.characterTyping : loc.writeSomething))
                                : loc.transitionHint,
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
                  SizedBox(width: isDesktop ? 8 : 2),
                  IconButton(
                    icon: Icon(
                      (textController.text.isNotEmpty || onRecord == null) && !isRecording
                          ? Icons.send
                          : isRecording
                          ? Icons.stop
                          : Icons.mic,
                      color: (!actionsAvailable) && !isRecording
                          ? theme.hintColor
                          : theme.colorScheme.primary,
                    ),
                    onPressed: (!actionsAvailable) && !isRecording
                        ? null
                        : () {
                            final handler =
                                onRecord != null && (isRecording || textController.text.isEmpty)
                                ? onRecord
                                : (textController.text.isNotEmpty ? onSend : null);

                            handler?.call();
                          },
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _CharacterPortraitCard extends StatelessWidget {
  final CharPreview character;
  final double size;
  final bool isThinking;

  const _CharacterPortraitCard({
    required this.character,
    required this.size,
    required this.isThinking,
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
        border: Border.all(color: theme.colorScheme.primary.withValues(alpha: 0.45), width: 1.5),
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
        child: Opacity(
          opacity: isThinking ? .5 : 1,
          child: PersonaAvatar(character, size: size, isCircle: false),
        ),
      ),
    );
  }
}

class _SwipeControlsRow extends StatelessWidget {
  final MessageView message;
  final bool isGenerating;
  final bool showControlButtons;
  final bool isAutoPlay;
  final bool isDesktop;
  final bool isRegenerationActive;
  final Color btnBgColor;
  final TTSPlayerService? player;
  final VoidCallback? onPrev;
  final VoidCallback? onNext;
  final VoidCallback? onRegenerate;
  final VoidCallback? onEdit;
  final Function(int messageId)? onPlayTTS;

  const _SwipeControlsRow({
    required this.message,
    required this.isGenerating,
    required this.isAutoPlay,
    required this.isDesktop,
    required this.btnBgColor,
    required this.showControlButtons,
    required this.isRegenerationActive,
    required this.player,
    this.onPrev,
    this.onNext,
    this.onRegenerate,
    this.onEdit,
    this.onPlayTTS,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final iconColor = theme.colorScheme.onSurfaceVariant;

    final double btnSize = isDesktop ? 30.0 : 38.0;
    final double arrowWidth = isDesktop ? 26.0 : 36.0;
    final double iconSize = isDesktop ? 17.0 : 20.0;
    final double gap = isDesktop ? 6.0 : 8.0;
    final player = this.player;

    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (showControlButtons)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isRegenerationActive) ...[
                Container(
                  height: btnSize,
                  decoration: BoxDecoration(
                    color: btnBgColor,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: theme.colorScheme.outlineVariant.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _miniBtn(
                        Icons.arrow_left_rounded,
                        onPrev,
                        iconColor,
                        width: arrowWidth,
                        height: btnSize,
                        iconSize: iconSize + 2,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          '${message.currentIndex} / ${message.totalVariants}',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: iconColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      _miniBtn(
                        Icons.arrow_right_rounded,
                        onNext,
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
              ],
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
          )
        else
          SizedBox.shrink(),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (player != null) ...[
              ValueListenableBuilder<bool>(
                valueListenable: player.isAutoEnabled,
                builder: (context, isAutoPlay, child) {
                  return _squareAction(
                    Icons.hdr_auto_rounded,
                    () => player.changeAutoTts(!isAutoPlay),
                    isAutoPlay ? theme.colorScheme.primary.withValues(alpha: 0.25) : btnBgColor,
                    isAutoPlay ? theme.colorScheme.primary : iconColor,
                    size: btnSize,
                    iconSize: iconSize,
                    borderColor: isAutoPlay
                        ? theme.colorScheme.primary.withValues(alpha: 0.5)
                        : theme.colorScheme.outlineVariant.withValues(alpha: 0.25),
                  );
                },
              ),
              SizedBox(width: gap),
              ValueListenableBuilder<int?>(
                valueListenable: player.activeMessageId,
                builder: (context, value, child) {
                  final isCurrentPlay = value != null && value == message.id;
                  return _squareAction(
                    isCurrentPlay ? Icons.stop : Icons.play_arrow_rounded,
                    () => onPlayTTS?.call(message.id),
                    btnBgColor,
                    iconColor,
                    size: btnSize,
                    iconSize: iconSize,
                    borderColor: theme.colorScheme.outlineVariant.withValues(alpha: 0.25),
                  );
                },
              ),
            ],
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
