import 'dart:io';

import 'package:den_ai/application/env.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/application/logger.dart';
import 'package:den_ai/application/routes.dart';
import 'package:den_ai/blocs/model_download/model_download_cubit.dart';
import 'package:den_ai/extensions/responsive_context.dart';
import 'package:den_ai/extensions/snackbar_ext.dart';
import 'package:den_ai/services/tts_player_service.dart';
import 'package:den_ai/tools/audio_record_tool.dart';
import 'package:den_ai/tools/stt_tool.dart';
import 'package:den_ai/widgets/app_scaffold.dart';
import 'package:den_ai/widgets/app_top_bar.dart';
import 'package:den_ai/widgets/dialogs/edit_title_dialog.dart';
import 'package:den_ai/widgets/dialogs/voice_settings.dart';
import 'package:den_ai/widgets/status.dart';
import 'package:den_ai/blocs/chat/chat_bloc.dart';
import 'package:den_ai/consts/consts.dart';
import 'package:den_ai/extensions/navigation_ext.dart';
import 'package:den_ai/models/models.dart';
import 'package:den_ai/tools/file_tool.dart';
import 'package:den_ai/widgets/character_message.dart';
import 'package:den_ai/widgets/dialogs/confirmation_dialog.dart';
import 'package:den_ai/widgets/dialogs/text_edit_dialog.dart';
import 'package:den_ai/widgets/dialogs/new_chat_confirmation_dialog.dart';
import 'package:den_ai/widgets/persona_avatar.dart';
import 'package:den_ai/widgets/user_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:path/path.dart' as p;

import '../widgets/chat_actions_menu.dart';
import '../widgets/dialogs/change_card_dialog.dart';

class ChatScreenArgs {
  final int? chatId;
  final int charId;

  ChatScreenArgs({this.chatId, required this.charId});
}

class ChatScreen extends StatefulWidget {
  final int? chatId;
  final int charId;

  ChatScreen({super.key, required ChatScreenArgs args})
    : charId = args.charId,
      chatId = args.chatId;

  @override
  State<StatefulWidget> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  AudioRecordTool? _audioRecordTool;
  TTSPlayerService? _ttsPlayerService;
  final LayerLink _inputBarLink = LayerLink();

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(
        0.0,
        // duration: const Duration(milliseconds: 100),
        // curve: Curves.easeOut,
      );
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    _audioRecordTool?.reset();
    _ttsPlayerService?.stop();
    super.dispose();
  }

  void _initPlayer(ChatLoadedState state) {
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
    final theme = Theme.of(context);
    final loc = AppLocalization.of(context);
    final status = AppStatus.of(context);
    final isDesktop = context.isDesktop;
    return BlocProvider<ChatBloc>(
      create: (context) =>
          ChatBloc(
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
          )..add(
            ShownChatEvent(
              chatId: widget.chatId,
              charId: widget.charId,
              lang: loc.locale.languageCode,
            ),
          ),
      child: BlocConsumer<ChatBloc, ChatState>(
        listenWhen: (prev, current) {
          return current is ChatErrorState ||
              (prev is ChatLoadedState &&
                  current is ChatLoadedState &&
                  prev.messages.length > current.messages.length) ||
              current is ChatRecordSuccessState;
        },
        listener: (context, state) {
          if (state is ChatLoadedState) {
            WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
          } else if (state is ChatErrorState) {
            if (state.errType == ErrType.loadChat) {
              context.pop();
            }
            if (state.lastUserMessage != null) {
              _textController.text = state.lastUserMessage!;
            }
          } else if (state is ChatRecordSuccessState) {
            _textController.text = state.text;
          }
        },
        builder: (context, state) {
          if (state is ChatLoadedState) _initPlayer(state);
          final isActionsBlocked = state is! ChatLoadedState || state.isAiTyping;
          final title = state is! ChatLoadedState ? loc.chatTitle : state.title;
          final canEditTitle = state is ChatLoadedState && !state.isAiTyping;
          final bgFile =
              state is ChatLoadedState && state.background != null && state.background!.isNotEmpty
              ? FileImage(File(p.join(AppEnv.baseUrl, state.background)))
              : null;
          return AppScaffold(
            showAnimatedBackground: bgFile == null && state is ChatLoadedState,
            backgroundImage: bgFile,
            backgroundBlurSigma: 0.0,
            appBar: AppTopBar(
              //titleSpacing: 0,
              title: InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: canEditTitle ? () => _showEditTitleDialog(context, title) : null,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                  child: isDesktop
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [Flexible(child: Text(title, overflow: TextOverflow.ellipsis))],
                        )
                      : Row(
                          children: [
                            if (state is ChatLoadedState) ...[
                              PersonaAvatar(state.char, size: 35),
                              const SizedBox(width: 8),
                            ],
                            Expanded(child: Text(title, overflow: TextOverflow.ellipsis)),
                          ],
                        ),
                ),
              ),
              actions: [
                if (_ttsPlayerService != null)
                  Tooltip(
                    message: isActionsBlocked ? loc.empty : loc.voiceSettingsHint,
                    child: IconButton(
                      icon: const Icon(
                        Icons.record_voice_over_outlined,
                        color: Colors.white,
                        size: 24,
                      ),
                      onPressed: isActionsBlocked
                          ? null
                          : () => _showVoiceSettings(context, loc, theme),
                    ),
                  ),
                if (!isActionsBlocked && state.char.type != CharType.system)
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.white, size: 24),
                    tooltip: isActionsBlocked ? loc.empty : loc.editPrompts,
                    onPressed: isActionsBlocked
                        ? null
                        : () async {
                            _ttsPlayerService?.stop();
                            await Navigator.of(
                              context,
                            ).pushNamed(AppRoutes.characterEdit, arguments: state.char.id);
                            if (context.mounted) {
                              context.read<ChatBloc>().add(
                                UpdateCharacterEvent(loc.locale.languageCode),
                              );
                            }
                          },
                  ),
                Tooltip(
                  message: isActionsBlocked ? loc.empty : loc.historyTooltip,
                  child: IconButton(
                    icon: const Icon(Icons.menu_book, color: Colors.white, size: 24),
                    onPressed: isActionsBlocked
                        ? null
                        : () {
                            _showSummaryEditDialog(context, loc, state.summary, isDesktop);
                          },
                  ),
                ),
                Tooltip(
                  message: isActionsBlocked ? loc.empty : loc.newChatTooltip,
                  child: IconButton(
                    icon: const Icon(Icons.add_box_outlined, color: Colors.white, size: 26),
                    onPressed: isActionsBlocked
                        ? null
                        : () {
                            _showNewChatConfirmationDialog(context, loc);
                          },
                  ),
                ),
              ],
            ),
            body: _buildBody(context, loc, theme, state, status, isDesktop, bgFile),
          );
        },
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    AppLocalization loc,
    ThemeData theme,
    ChatState state,
    AppStatus status,
    bool isDesktop,
    FileImage? bgFile,
  ) {
    if (state is ChatLoadingState ||
        (state is ChatErrorState && state.errType == ErrType.sendMessage)) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state is ChatErrorState) {
      return Center(
        child: Text(
          AppLocalization.of(context).getError(state.errType, state.error),
          style: const TextStyle(color: Colors.red),
        ),
      );
    }

    if (state is ChatLoadedState) {
      final messages = state.messages.reversed.toList();
      return Container(
        // decoration: BoxDecoration(
        //   color: theme.scaffoldBackgroundColor,
        //   image: bgFile != null ? DecorationImage(image: bgFile, fit: BoxFit.cover) : null,
        // ),
        child: Stack(
          children: [
            // if (bgUrl != null)
            //   Positioned.fill(
            //     child: BackdropFilter(
            //       filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
            //       child: Container(
            //         color: Colors.black.withValues(alpha: 0.4),
            //       ),
            //     ),
            //   ),
            Column(
              children: [
                Expanded(
                  child: SelectionArea(
                    child: ListView.builder(
                      reverse: true,
                      controller: _scrollController,
                      padding: const EdgeInsets.all(16),
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        final message = messages[index];
                        return _buildMessageBubble(
                          context,
                          loc,
                          theme,
                          status,
                          message,
                          state.char,
                          state.userCard,
                          state.isAiTyping,
                          state.messages.last.id == message.id,
                          state.voice,
                          isDesktop: isDesktop,
                        );
                      },
                    ),
                  ),
                ),
                _buildInputZone(
                  context,
                  loc,
                  state.userCard,
                  state.availableCards,
                  state.isAiTyping || (_audioRecordTool != null && _audioRecordTool!.isRecording),
                  isDesktop,
                  state.soundFeatureAvailable,
                ),
              ],
            ),

            if (state.selectedImageFile != null)
              CompositedTransformFollower(
                link: _inputBarLink,
                showWhenUnlinked: false,
                targetAnchor: isDesktop ? Alignment.topLeft : Alignment.topRight,
                followerAnchor: isDesktop ? Alignment.bottomLeft : Alignment.bottomRight,
                offset: Offset(isDesktop ? 8 : -8, -4),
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
                      child: Image.file(state.selectedImageFile!, fit: BoxFit.contain),
                    ),

                    Positioned(
                      top: isDesktop ? -6 : -10,
                      right: isDesktop ? -6 : null,
                      left: isDesktop ? null : -10,
                      child: InkWell(
                        onTap: () {
                          context.read<ChatBloc>().add(SelectImageEvent(null));
                        },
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
      );
    }

    return Center(child: Text(loc.selectChat));
  }

  Widget _buildMessageBubble(
    BuildContext context,
    AppLocalization loc,
    ThemeData theme,
    AppStatus status,
    MessageView message,
    Char char,
    UserCard? user,
    bool isTyping,
    bool isLastMessage,
    String? voice, {
    bool isDesktop = true,
  }) {
    late Widget messageWidget;
    final isRegenerationActive =
        status.chatAvailable &&
        !isTyping &&
        isLastMessage &&
        message.parentId != null &&
        message.parentId! > 0;
    if (message.role == MessageRole.user) {
      messageWidget = UserMessage(
        message: message,
        card: user,
        onEditMessage: isTyping
            ? null
            : (_) => _showEditMessageDialog(context, loc, message, isDesktop),
        onDeleteMessage: isTyping ? null : (messageId) => _onDeleteMessage(context, loc, messageId),
        isDesktop: isDesktop,
      );
    } else {
      messageWidget = CharacterMessage(
        char: char,
        message: message,
        isThinking: isTyping,
        player: _ttsPlayerService,
        onEditMessage: isTyping
            ? null
            : (_) => _showEditMessageDialog(context, loc, message, isDesktop),

        onSwitchMessage: isRegenerationActive
            ? (messageId, direction) {
                context.read<ChatBloc>().add(
                  SwitchMessageBranchEvent(messageId: messageId, direction: direction),
                );
              }
            : null,
        onRegenerateMessage: isRegenerationActive
            ? (messageId) {
                context.read<ChatBloc>().add(
                  RegenerateLastAiMessageEvent(
                    messageId,
                    loc.locale.languageCode,
                    status.embeddingsAvailable,
                  ),
                );
              }
            : null,
        onPlayTTS: _ttsPlayerService != null
            ? (id) {
                if (voice != null) {
                  final player = _ttsPlayerService;
                  if (player != null) {
                    if (player.activeMessageId.value == null ||
                        player.activeMessageId.value! != id) {
                      _ttsPlayerService?.playMessage(
                        messageId: message.id,
                        fullText: message.content,
                        voice: voice,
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
        isDesktop: isDesktop,
      );
    }

    return Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: messageWidget);
  }

  void _showSummaryEditDialog(
    BuildContext context,
    AppLocalization loc,
    String currentSummary,
    bool isDesktop,
  ) async {
    final chatBloc = context.read<ChatBloc>();
    final newText = await TextEditDialog.open(
      context,
      currentSummary,
      title: loc.historyTitle,
      description: loc.historySubtitle,
      hint: loc.emptyHistory,
      icon: Icons.auto_stories,
      isDesktop: isDesktop,
    );
    if (newText != null && newText != currentSummary.trim()) {
      chatBloc.add(UpdateChatSummaryEvent(newSummary: newText));
    }
  }

  void _onDeleteMessage(BuildContext context, AppLocalization loc, int messageId) async {
    final res = await ConfirmationDialog.open(
      context,
      loc.removeMessageTitle,
      loc.removeMessageAlert,
    );
    if (res == true && context.mounted) {
      context.read<ChatBloc>().add(DeleteMessageEvent(messageId: messageId));
    }
  }

  void _showEditMessageDialog(
    BuildContext context,
    AppLocalization loc,
    Message message,
    bool isDesktop,
  ) async {
    final chatBloc = context.read<ChatBloc>();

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

  Widget _buildInputZone(
    BuildContext context,
    AppLocalization loc,
    UserCard? userCard,
    List<UserCard> availableCards,
    bool isBlocked,
    bool isDesktop,
    bool soundFeatureAvailable,
  ) {
    final theme = Theme.of(context);
    final hasUserCard = userCard != null;
    final status = AppStatus.of(context);
    final imgAv = status.visionAvailable;
    final chatAv = status.chatAvailable;
    final isRecording = _audioRecordTool != null && _audioRecordTool!.isRecording;
    final currentText = _textController.text;

    return CompositedTransformTarget(
      link: _inputBarLink,
      child: Builder(
        builder: (context) {
          final isWide = MediaQuery.sizeOf(context).width > UIConsts.workspaceWidth;
          return Container(
            padding: isDesktop
                ? const EdgeInsets.all(12)
                : const EdgeInsets.only(top: 12, bottom: 12),

            decoration: BoxDecoration(
              color: Theme.of(context).appBarTheme.backgroundColor,
              borderRadius: isWide
                  ? const BorderRadius.vertical(top: Radius.circular(16))
                  : BorderRadius.zero,
            ),
            child: SafeArea(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (isDesktop) ...[
                    IconButton(
                      tooltip: isBlocked
                          ? loc.empty
                          : (imgAv ? loc.attachImage : loc.visionUnavailable),
                      icon: Icon(Icons.attach_file, color: theme.hintColor, size: 22),
                      onPressed: isBlocked || !imgAv ? null : () => _pickImage(context),
                    ),
                    const SizedBox(width: 4),
                    Tooltip(
                      message: isBlocked
                          ? loc.empty
                          : hasUserCard
                          ? loc.changeRoleButton
                          : loc.selectRoleButton,
                      child: InkWell(
                        onTap: isBlocked
                            ? null
                            : () => _showChangeCardDialog(context, loc, availableCards, userCard),
                        borderRadius: BorderRadius.circular(22),
                        child: PersonaAvatar(userCard, size: isDesktop ? 50 : 30),
                      ),
                    ),
                  ] else
                    ChatActionsMenu(
                      userCard: userCard,
                      isBlocked: isBlocked,
                      roleButtonText: hasUserCard ? loc.changeRoleButton : loc.selectRoleButton,
                      attachImageText: loc.attachImage,
                      onChangeRole: () =>
                          _showChangeCardDialog(context, loc, availableCards, userCard),
                      onAttachImage: () => _pickImage(context),
                    ),
                  SizedBox(width: isDesktop ? 20 : 0),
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
                              if (!isBlocked) _sendMessage(context, loc, status);
                              return null;
                            },
                          ),
                        },
                        child: TextField(
                          keyboardType: TextInputType.multiline,
                          minLines: 1,
                          maxLines: 4,
                          controller: _textController,
                          style: const TextStyle(color: Colors.white),
                          enabled: !isBlocked && chatAv,
                          onChanged: (val) => setState(() {}),
                          decoration: InputDecoration(
                            hintText: isBlocked
                                ? (isRecording ? loc.recordingProcess : loc.characterTyping)
                                : (chatAv ? loc.writeSomething : loc.chatUnavailable),
                            fillColor: theme.cardColor,
                            filled: true,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(isDesktop ? 20 : 12)),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: isDesktop
                                ? EdgeInsets.symmetric(horizontal: 16, vertical: 10)
                                : EdgeInsets.all(6),
                          ),
                          onSubmitted: (text) =>
                              isBlocked ? null : _sendMessage(context, loc, status),
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      (currentText.isNotEmpty || !soundFeatureAvailable) && !isRecording
                          ? Icons.send
                          : isRecording
                          ? Icons.stop
                          : Icons.mic,
                      color: (isBlocked || !chatAv) && !isRecording
                          ? theme.hintColor
                          : theme.colorScheme.primary,
                    ),
                    onPressed: (isBlocked || !chatAv) && !isRecording
                        ? null
                        : () {
                            if (isRecording) {
                              _recording(context, soundFeatureAvailable);
                            } else if (currentText.isNotEmpty || !soundFeatureAvailable) {
                              _sendMessage(context, loc, status);
                            } else {
                              _recording(context, soundFeatureAvailable);
                            }
                          },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _pickImage(BuildContext context) async {
    final image = await FileTool.pickImage();
    if (image != null && context.mounted) {
      context.read<ChatBloc>().add(SelectImageEvent(image));
    }
  }

  Future<void> _showVoiceSettings(
    BuildContext context,
    AppLocalization loc,
    ThemeData theme,
  ) async {
    final bloc = context.read<ChatBloc>();
    if (bloc.state is! ChatLoadedState) return;
    final state = bloc.state as ChatLoadedState;
    final prepared = state.voice?.split(':');
    showVoiceSettingsModal(
      context,
      currentLanguage: prepared?[1] ?? loc.locale.languageCode,
      currentVoiceId: prepared?[0] ?? '0',
      onSave: (lang, voice) {
        final voiceStr = '$voice:$lang';
        if (state.voice != voiceStr) {
          _ttsPlayerService?.stop();
          bloc.add(ChatChangeVoiceEvent(voiceStr));
        }
      },
    );
  }

  void _showChangeCardDialog(
    BuildContext context,
    AppLocalization loc,
    List<UserCard> availableCards,
    UserCard? current,
  ) async {
    final chatBloc = context.read<ChatBloc>();
    final res = await ChangeCardDialog.open(context, availableCards, current);

    if (res != null && res.id != current?.id) {
      chatBloc.add(ChangeUserCardEvent(res.id, loc.locale.languageCode));
    }
  }

  void _showNewChatConfirmationDialog(BuildContext context, AppLocalization loc) async {
    final chatBloc = context.read<ChatBloc>();
    final res = await NewChatConfirmationDialog.open(context);
    if (res != null) {
      _ttsPlayerService?.stop();
      chatBloc.add(StartNewChatSessionEvent(res.deleteCurrent, loc.locale.languageCode));
    }
  }

  void _sendMessage(BuildContext context, AppLocalization loc, AppStatus status) {
    if (_textController.text.trim().isEmpty) return;
    context.read<ChatBloc>().add(
      SendUserMessageEvent(
        _textController.text,
        status.embeddingsAvailable,
        loc.locale.languageCode,
      ),
    );
    _textController.clear();
  }

  Future<void> _recording(BuildContext context, bool soundFeatureAvailable) async {
    if (!soundFeatureAvailable) return;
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
        context.read<ChatBloc>().add(RecordedUserMessageEvent(samples: samples));
      }
    }
  }

  Future<void> _showEditTitleDialog(BuildContext context, String currentTitle) {
    return EditTitleDialog.open(context, currentTitle, (newTitle) {
      if (newTitle.isNotEmpty && newTitle != currentTitle && context.mounted) {
        context.read<ChatBloc>().add(ChatTitleChangedEvent(newTitle));
      }
    });
  }
}

class SendMessageIntent extends Intent {
  const SendMessageIntent();
}
