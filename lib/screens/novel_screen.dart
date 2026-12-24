import 'dart:io';
import 'dart:math' as math;
import 'dart:ui';

import 'package:den_ai/application/env.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/application/logger.dart';
import 'package:den_ai/blocs/model_download/model_download_cubit.dart';
import 'package:den_ai/blocs/novel/novel_bloc.dart';
import 'package:den_ai/consts/consts.dart';
import 'package:den_ai/extensions/navigation_ext.dart';
import 'package:den_ai/extensions/responsive_context.dart';
import 'package:den_ai/extensions/snackbar_ext.dart';
import 'package:den_ai/models/models.dart';
import 'package:den_ai/services/tts_player_service.dart';
import 'package:den_ai/tools/audio_record_tool.dart';
import 'package:den_ai/tools/file_tool.dart';
import 'package:den_ai/tools/stt_tool.dart';
import 'package:den_ai/widgets/app_scaffold.dart';
import 'package:den_ai/widgets/app_top_bar.dart';
import 'package:den_ai/widgets/dialogs/choice_dialog.dart';
import 'package:den_ai/widgets/dialogs/novel_history.dart';
import 'package:den_ai/widgets/dialogs/text_edit_dialog.dart';
import 'package:den_ai/widgets/dialogs/voice_settings.dart';
import 'package:den_ai/widgets/locations_menu_button.dart';
import 'package:den_ai/widgets/novel_bottom_hud.dart';
import 'package:den_ai/widgets/status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

class NovelScreen extends StatefulWidget {
  final int sessionId;

  const NovelScreen({super.key, required this.sessionId});

  @override
  State<StatefulWidget> createState() => _NovelScreenState();
}

class _NovelScreenState extends State<NovelScreen> {
  late TextEditingController _messageController;
  AudioRecordTool? _audioRecordTool;
  TTSPlayerService? _ttsPlayerService;

  @override
  void initState() {
    super.initState();
    _messageController = TextEditingController();
    _messageController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _messageController.dispose();
    _audioRecordTool?.reset();
    _ttsPlayerService?.stop();
    super.dispose();
  }

  void _initPlayer(NovelLoadSuccessState state) {
    try {
      if (state.soundFeatureAvailable) {
        _ttsPlayerService ??= GetIt.instance.get();
      } else {
        _ttsPlayerService?.stop();
        _ttsPlayerService = null;
      }
    } catch (e, st) {
      AppLogger.error('TTSPlayerService create', error: e, stackTrace: st);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalization.of(context);
    final theme = Theme.of(context);
    final isDesktop = context.isDesktop;
    return BlocProvider(
      create: (context) => NovelBloc(
        GetIt.instance.get(),
        GetIt.instance.get(),
        GetIt.instance.get(),
        GetIt.instance.get(),
        GetIt.instance.get(),
        GetIt.instance.get(),
        GetIt.instance.get(),
        GetIt.instance.get(),
        GetIt.instance.get(),
        context.notifyBloc,
        context.read<ModelDownloadCubit>(),
      )..add(ShownNovelEvent(widget.sessionId, loc.locale.languageCode)),
      child: BlocConsumer<NovelBloc, NovelState>(
        listener: (context, state) {
          if (state is NovelErrorState) {
            context.pop();
          } else if (state is RecordSuccessState) {
            _messageController.text = state.text;
          }
        },
        builder: (context, state) {
          if (state is NovelErrorState) {
            return AppScaffold(
              showAnimatedBackground: false,
              body: Center(child: Text(loc.getError(state.errType))),
            );
          } else if (state is NovelLoadSuccessState) {
            _initPlayer(state);
            NovelTransitionViewData? transition;
            if (state.targetLocationId != null) {
              transition = NovelTransitionViewData(
                from: state.location,
                to: state.allLocations.firstWhere((l) => l.id == state.targetLocationId),
              );
            }
            final status = AppStatus.of(context);
            final location = state.location;
            final char = state.char;
            final background = location.getBackground(AppEnv.baseUrl);
            final locationBg = background != null ? FileImage(File(background)) : null;
            final message = state.messages.isNotEmpty ? state.messages.last : null;
            final isCharacterThinking =
                message != null &&
                (message.role != MessageRole.assistant ||
                    (state.isAiTyping && message.id != Consts.messageTmp));
            final isRegenerationActive =
                status.chatAvailable &&
                message != null &&
                message.parentId != null &&
                message.parentId! > 0;

            final sprite = state.char?.sprites
                .where((s) => s.name == Consts.defaultEmotion)
                .firstOrNull
                ?.getPath(AppEnv.baseUrl);

            final actionsAvailable =
                !state.isAiTyping && !state.isRecognizing && transition == null;

            return AppScaffold(
              extendBodyBehindAppBar: true,
              backgroundImage: locationBg,
              backgroundBlurSigma: 0.0,
              backgroundImageOpacity: 1,
              showAnimatedBackground: locationBg == null,
              appBar: AppTopBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                shape: Border.all(width: 0, color: Colors.transparent),
                title: Text(
                  location.title,
                  style: const TextStyle(shadows: [Shadow(blurRadius: 8, color: Colors.black87)]),
                ),
                actions: [
                  if (_ttsPlayerService != null)
                    IconButton.filledTonal(
                      tooltip: actionsAvailable ? loc.voiceSettingsHint : loc.empty,
                      icon: const Icon(Icons.record_voice_over_outlined),
                      onPressed: state.isAiTyping
                          ? null
                          : () => _showVoiceSettings(context, loc, theme),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.indigo.shade400,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        minimumSize: Size.zero,
                        iconSize: 22,
                      ),
                    ),
                  const SizedBox(width: 8),
                  if (state.isWithInvitedChar)
                    ElevatedButton.icon(
                      onPressed: actionsAvailable
                          ? () => _returnToHomeLocation(context, loc)
                          : null,
                      icon: const Icon(Icons.arrow_back, size: 18),
                      label: Text(loc.locationBackMenuBtn),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo.shade400,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        minimumSize: Size.zero,
                        padding: EdgeInsets.all(9),
                      ),
                    )
                  else
                    LocationsMenuButton(
                      locations: state.allLocations,
                      currentLocation: state.location,
                      onLocationSelected: state.isAiTyping || transition != null
                          ? null
                          : (location) => _gotoLocation(context, loc, location, state.location),
                    ),
                  const SizedBox(width: 8),
                  IconButton.filledTonal(
                    onPressed: actionsAvailable ? () => _openHistorySheet(context) : null,
                    tooltip: actionsAvailable ? loc.dialogHistory : loc.empty,
                    icon: const Icon(Icons.history_edu_outlined),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.indigo.shade400,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      minimumSize: Size.zero,
                      iconSize: 22,
                    ),
                  ),
                ],
              ),
              body: SafeArea(
                top: false,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isShowAvatar =
                        sprite == null && char != null && char.type != CharType.novelNarrator;
                    final hudHeight = isDesktop
                        ? (constraints.maxHeight * 0.4).clamp(250.0, 450.0) +
                              (isShowAvatar ? 290 : 0)
                        : (constraints.maxHeight * 0.55).clamp(300.0, 550.0) +
                              (isShowAvatar ? 140 : 0);

                    return Stack(
                      fit: StackFit.expand,
                      children: [
                        // if (locationBg != null)
                        //   Image(image: locationBg, fit: BoxFit.cover, gaplessPlayback: true),

                        if (char != null && char.type != CharType.novelNarrator && sprite != null)
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            height: math.min(constraints.maxHeight * 0.9, 1040.0),
                            child: AnimatedOpacity(
                              opacity: transition == null ? 1.0 : 0.0,
                              duration: const Duration(milliseconds: 250),
                              child: ClipRect(
                                child: OverflowBox(
                                  maxWidth: double.infinity,
                                  alignment: Alignment.bottomCenter,
                                  child: TweenAnimationBuilder<double>(
                                    tween: Tween<double>(end: isCharacterThinking ? 0.45 : 0.0),
                                    duration: const Duration(milliseconds: 250),
                                    curve: Curves.easeInOut,
                                    builder: (context, alpha, child) {
                                      return ColorFiltered(
                                        colorFilter: ColorFilter.mode(
                                          Colors.black.withValues(alpha: alpha),
                                          BlendMode.srcATop,
                                        ),
                                        child: child,
                                      );
                                    },
                                    child: Image(
                                      image: FileImage(File(sprite)),
                                      fit: BoxFit.fitHeight,
                                      alignment: Alignment.bottomCenter,
                                      gaplessPlayback: true,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: SizedBox(
                            height: hudHeight,
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(isDesktop ? 16 : 0, 0, isDesktop ? 16 : 0, isDesktop ? 12 : 0),
                              child: NovelBottomHud(
                                message: message,
                                character: state.char,
                                lockMessageDate: state.lockMessageDate,
                                textController: _messageController,
                                player: _ttsPlayerService,
                                transition: transition,
                                isGenerating: state.isAiTyping,
                                isShowInput: state.chatId != null,
                                isShowAvatar: isShowAvatar,
                                isCharacterThinking: isCharacterThinking,
                                isRegenerationActive: isRegenerationActive,
                                isRecording: _audioRecordTool?.isRecording ?? false,
                                chatAvailable: status.chatAvailable,
                                imageFile: state.selectedImageFile,
                                onSend: () {
                                  if (state.isRecognizing || !actionsAvailable) return;
                                  _sendMessage(context);
                                },
                                onRecord: _ttsPlayerService != null && !state.isRecognizing
                                    ? () => _recording(context)
                                    : null,
                                onEditMessage: message != null
                                    ? () => _showEditMessageDialog(context, loc, message, isDesktop)
                                    : null,
                                onPrevSwipe: (messageId) {
                                  context.read<NovelBloc>().add(
                                    SwitchMessageBranchEvent(
                                      messageId: messageId,
                                      direction: MessageDirection.left,
                                    ),
                                  );
                                },
                                onNextSwipe: (messageId) {
                                  context.read<NovelBloc>().add(
                                    SwitchMessageBranchEvent(
                                      messageId: messageId,
                                      direction: MessageDirection.right,
                                    ),
                                  );
                                },
                                onRegenerate: (messageId) {
                                  context.read<NovelBloc>().add(
                                    RegenerateLastAiMessageEvent(
                                      messageId,
                                      loc.locale.languageCode,
                                      AppStatus.of(context).embeddingsAvailable,
                                    ),
                                  );
                                },
                                onPickImage: () => _pickImage(context),
                                onResetImage: () => _resetImage(context),
                                onPlayTTS: message != null && _ttsPlayerService != null
                                    ? (id) {
                                        if (state.voice != null) {
                                          final player = _ttsPlayerService;
                                          if (player != null) {
                                            if (player.activeMessageId.value == null ||
                                                player.activeMessageId.value! != id) {
                                              _ttsPlayerService?.playMessage(
                                                messageId: message.id,
                                                fullText: message.content,
                                                voice: state.voice!,
                                              );
                                            } else {
                                              player.stop();
                                            }
                                          }
                                        } else {
                                          _showVoiceSettings(context, loc, theme);
                                        }
                                      }
                                    : null,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            );
          }

          return const AppScaffold(
            showAnimatedBackground: false,
            body: Center(child: CircularProgressIndicator()),
          );
        },
      ),
    );
  }

  void _sendMessage(BuildContext context) {
    final message = _messageController.text.trim();
    if (message.isEmpty) return;
    context.read<NovelBloc>().add(
      SendUserMessageEvent(
        _messageController.text,
        AppStatus.of(context).embeddingsAvailable,
        AppLocalization.of(context).locale.languageCode,
      ),
    );
    _messageController.clear();
  }

  Future<void> _recording(BuildContext context) async {
    if (_ttsPlayerService == null) return;
    if (_audioRecordTool == null || !_audioRecordTool!.isRecording) {
      _audioRecordTool ??= GetIt.instance.get<AudioRecordTool>();
      await _audioRecordTool!.startRecording();
      setState(() {});
    } else {
      final sttTool = GetIt.instance.get<STTTool>();
      final initializeFuture = sttTool.init();
      final samples = await _audioRecordTool!.stopRecording();
      if (samples.length < 3200) {
        setState(() {});
        return;
      }
      await initializeFuture; // must be initialized
      if (context.mounted) {
        context.read<NovelBloc>().add(RecordedUserMessageEvent(samples: samples));
      }
    }
  }

  void _showEditMessageDialog(
    BuildContext context,
    AppLocalization loc,
    Message message,
    bool isDesktop,
  ) async {
    final chatBloc = context.read<NovelBloc>();

    String editableContent = message.content;
    if (message.imagePath != null && message.imagePath!.isNotEmpty) {
      final regExp = RegExp(r'!\[.*?\]\((.*?)\)');
      final matches = regExp.allMatches(editableContent);

      for (final match in matches) {
        final String extractedUrl = match.group(1) ?? '';
        if (extractedUrl.contains(message.imagePath!)) {
          editableContent = editableContent
              .replaceRange(match.start, match.end, MessageTags.img)
              .trim();
          break;
        }
      }
    }

    final newText = await TextEditDialog.open(
      context,
      editableContent,
      title: loc.editText,
      icon: Icons.edit_note,
      isDesktop: isDesktop,
    );

    if (newText != null && newText.isNotEmpty && newText != editableContent) {
      chatBloc.add(EditMessageEvent(messageId: message.id, newContent: newText));
    }
  }

  void _returnToHomeLocation(BuildContext context, AppLocalization loc) {
    _ttsPlayerService?.stop();
    context.read<NovelBloc>().add(
      ReturnFromGuestLocationEvent(
        lang: loc.locale.languageCode,
        getReturnToMessage: loc.getReturnToMessage,
        getReturnToMessageEmpty: loc.getReturnToMessageEmpty,
      ),
    );
  }

  void _gotoLocation(
    BuildContext context,
    AppLocalization loc,
    NovelLocation target,
    NovelLocation current,
  ) async {
    bool inviteChar = false;
    if (target.isSocial &&
        current.character != null &&
        current.character!.type != CharType.novelNarrator) {
      final res = await ChoiceDialog.open(
        context,
        loc.moveLocationChoiceTitle(target.title),
        loc.moveLocationChoiceLabel,
        [loc.moveSolo, loc.moveWithCharacter],
      );
      if (res == null) return;
      inviteChar = res == 1;
    }

    if (context.mounted) {
      _ttsPlayerService?.stop();
      context.read<NovelBloc>().add(
        MoveToLocationEvent(
          targetLocationId: target.id,
          isInviteChar: inviteChar,
          lang: loc.locale.languageCode,
          getMoveToMessage: loc.getMoveToMessage,
        ),
      );
    }
  }

  void _openHistorySheet(BuildContext context) {
    final novelBloc = context.read<NovelBloc>();
    final loc = AppLocalization.of(context);

    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierDismissible: true,
        barrierColor: Colors.black.withValues(alpha: 0.72),
        transitionDuration: const Duration(milliseconds: 180),
        reverseTransitionDuration: const Duration(milliseconds: 150),
        pageBuilder: (_, _, _) => BlocProvider.value(
          value: novelBloc,
          child: NovelHistoryOverlay(loc: loc),
        ),
        transitionsBuilder: (_, animation, _, child) => BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 4.0 * animation.value, sigmaY: 4.0 * animation.value),
          child: FadeTransition(opacity: animation, child: child),
        ),
      ),
    );
  }

  Future<void> _showVoiceSettings(
    BuildContext context,
    AppLocalization loc,
    ThemeData theme,
  ) async {
    final bloc = context.read<NovelBloc>();
    if (bloc.state is! NovelLoadSuccessState) return;
    final state = bloc.state as NovelLoadSuccessState;
    final prepared = state.voice?.split(':');
    showVoiceSettingsModal(
      context,
      currentLanguage: prepared?[1] ?? loc.locale.languageCode,
      currentVoiceId: prepared?[0] ?? '0',
      onSave: (lang, voice) {
        final voiceStr = '$voice:$lang';
        if (state.voice != voiceStr) {
          _ttsPlayerService?.stop();
          bloc.add(ChangeVoiceEvent(voiceStr));
        }
      },
    );
  }

  Future<void> _pickImage(BuildContext context) async {
    final image = await FileTool.pickImage();
    if (image != null && context.mounted) {
      context.read<NovelBloc>().add(SelectImageEvent(image));
    }
  }

  Future<void> _resetImage(BuildContext context) async {
    context.read<NovelBloc>().add(SelectImageEvent(null));
  }
}

class NovelTransitionViewData {
  final NovelLocation from;
  final NovelLocation to;

  NovelTransitionViewData({required this.from, required this.to});
}
