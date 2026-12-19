import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/application/logger.dart';
import 'package:den_ai/blocs/model_download/model_download_cubit.dart';
import 'package:den_ai/blocs/notify/notify_bloc.dart';
import 'package:den_ai/clients/openai_client.dart';
import 'package:den_ai/consts/consts.dart';
import 'package:den_ai/extensions/chat_helper.dart';
import 'package:den_ai/managers/lore_vector_storage.dart';
import 'package:den_ai/models/models.dart';
import 'package:den_ai/repositories/characters_repository.dart';
import 'package:den_ai/repositories/chats_repository.dart';
import 'package:den_ai/repositories/novel_repository.dart';
import 'package:den_ai/repositories/settings_repository.dart';
import 'package:den_ai/services/chat_generation_service.dart';
import 'package:den_ai/services/lore_search_service.dart';
import 'package:den_ai/services/token_counter_service.dart';
import 'package:den_ai/tools/file_tool.dart';
import 'package:den_ai/tools/prompt_renderer.dart';
import 'package:den_ai/tools/stt_tool.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'novel_event.dart';

part 'novel_state.dart';

class NovelBloc extends Bloc<NovelEvent, NovelState> with ChatHelper {
  static const String defUser = 'User';
  final NovelRepository _novelRepository;
  final ChatGenerationService _generationService;
  final TokenCounterService _tokenCounterService;
  final LoreSearchService _loreSearchService;
  final LoreVectorStorage _loreVectorStorage;
  final OpenAIClient _client;
  final ChatsRepository _chatRepository;
  final SettingsRepository _settingsRepository;
  final CharactersRepository _charactersRepository;
  // final UserCardsRepository _userCardsRepository;
  final NotifyBloc _notification;
  // final ModelDownloadCubit _download;
  StreamSubscription<ModelDownloadState>? _downloadSub;
  StreamSubscription<StreamMessage>? _messageSubscription;
  STTTool? sttTool;
  // TTSPlayerService? _ttsPlayerService;

  // final Map<int, List<List<double>>> _loreVectors = {};

  @override
  ChatsRepository get chatRepository => _chatRepository;
  @override
  TokenCounterService get tokenCounter => _tokenCounterService;
  @override
  SettingsRepository get settingsRepository => _settingsRepository;
  @override
  LoreSearchService get loreSearchService => _loreSearchService;
  @override
  LoreVectorStorage get loreVectorStorage => _loreVectorStorage;
  @override
  OpenAIClient get client => _client;
  @override
  ChatGenerationService get generationService => _generationService;
  @override
  NotifyBloc get notification => _notification;

  final ValueNotifier<int> backgroundTasksCount = ValueNotifier<int>(0);

  NovelBloc(
    this._novelRepository,
    this._client,
    this._generationService,
    this._tokenCounterService,
    this._loreSearchService,
    this._loreVectorStorage,
    this._chatRepository,
    this._settingsRepository,
    this._charactersRepository,
    // this._userCardsRepository,
    this._notification,
    // this._download,
  ) : super(NovelInitialState()) {
    on<ShownNovelEvent>(_onShown);
    on<SendUserMessageEvent>(_onSendUserMessage);
    on<ReceivedAiTokenEvent>(_onReceivedAiToken);
    on<ReceivedAiTokenErrorEvent>(_onReceivedAiTokenError);
    // on<ChangeUserCardEvent>(_onChangeUserCard);
    // on<StartNewChatSessionEvent>(_onStartNewChatSession);
    on<SwitchMessageBranchEvent>(_onSwitchMessageBranch);
    on<RegenerateLastAiMessageEvent>(_onRegenerateMessage);
    on<EditMessageEvent>(_onEditMessage);
    on<MoveToLocationEvent>(_onMoveToLocation);
    on<ReturnFromGuestLocationEvent>(_onReturnFromGuestLocation);
    // on<DeleteMessageEvent>(_onDeleteMessage);
    // on<UpdateChatSummaryEvent>(_onUpdateChatSummary);
    // on<SelectImageEvent>(_onSelectImage);
    // on<UpdateCharacterEvent>(_onUpdateCharacter);
    // on<RecordedUserMessageEvent>(_onRecordedUserMessage);
    // on<ChatChangeVoiceEvent>(_onChangeVoiceEvent);
    // on<ModelsDownloadedEvent>(_onModelsDownloadedEvent);
    // on<ChatTitleChangedEvent>(_onChatTitleChanged);

    _messageSubscription = _generationService.allMessagesStream.listen(
      (message) => add(ReceivedAiTokenEvent(message)),
      onError: (e, _) {
        if (e is StreamMessageError) add(ReceivedAiTokenErrorEvent(e));
      },
      cancelOnError: false,
    );
    //
    // _downloadSub = _download.stream.listen((downloadState) {
    //   if (downloadState is ModelDownloadLoadingState &&
    //       downloadState.stage == DownloadStage.completed) {
    //     add(ModelsDownloadedEvent());
    //   }
    // });
  }

  @override
  Future<void> close() {
    _messageSubscription?.cancel();
    _messageSubscription = null;
    _downloadSub?.cancel();
    _downloadSub = null;
    //sttTool?.dispose();
    return super.close();
  }

  void _onShown(ShownNovelEvent event, Emitter<NovelState> emit) async {
    emit(NovelLoadingState());
    try {
      final session = await _novelRepository.getSessionById(event.sessionId);
      if (session == null) throw Exception('Session not found');
      var locationId = session.currentLocationId;
      if (locationId == null ||
          session.novel.locations.indexWhere((l) => l.id == locationId) == -1) {
        locationId = session.novel.locations.where((l) => l.isInitial).firstOrNull?.id;
        locationId ??= session.novel.locations.firstOrNull?.id;
      }

      if (locationId == null) throw Exception('Not locations');

      await _enterLocation(session.invitedCharId, session, locationId, event.lang, emit);
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.load, error: e, stackTrace: st));
      emit(NovelErrorState(ErrType.loadChat, e));
    }
  }

  Future<void> _enterLocation(
    int? invitedCharId,
    NovelSession session,
    int locationId,
    String lang,
    Emitter<NovelState> emit, {
    String? transitionNote,
    String? carriedSummary,
    String? lastAssistantText,
    int? fromId,
  }) async {
    final location = await _novelRepository.getLocationById(locationId);
    if (location == null) throw Exception('Location not found');

    Chat? chat;
    Char? char = invitedCharId != null
        ? await _charactersRepository.getCharacterById(invitedCharId)
        : null;

    NovelSessionNode? node;
    if (fromId == null) {
      node = await _novelRepository.getSessionNode(session, location);
    }
    if (node == null) {
      node ??= await _novelRepository.enterLocation(
        session: session,
        location: location,
        invitedCharacter: invitedCharId != null && char != null ? invitedCharId : null,
      );
      session = node.session;
    }

    if (char == null) {
      if (location.character != null) {
        char = await _charactersRepository.getCharacterById(location.character!.id);
      } else {
        char = await _charactersRepository.getNovelNarrator();
      }
    }

    if (char != null) {
      chat = await _chatRepository.findChatByNovelNodeAndChar(
        charId: char.id,
        novelSessionNodeId: node.id,
      );
      if (chat == null) {
        final chatId = await _chatRepository.createNewChat(
          char.id,
          session.userCard?.id,
          title: char.titleName,
          voice: null,
          greeting: transitionNote != null ? '' : location.greeting,
          background: location.background,
          novelSessionNodeId: node.id,
        );

        chat = await _chatRepository.getChatById(chatId);
      }
    }

    final chatId = chat?.id;
    final messages = (char != null && chat != null) ? chat.messages : <Message>[];

    var isAiTyping = false;
    final settings = await _settingsRepository.getSettings();

    if (transitionNote != null && chat != null) {
      try {
        final noteId = await _chatRepository.insertMessage(
          chatId: chat.id,
          role: MessageRole.application,
          content: transitionNote,
          extra: lastAssistantText,
        );

        String? summary;
        if (carriedSummary != null) {
          await _chatRepository.addSummary(chat.id, noteId, carriedSummary);
          summary = carriedSummary;
        } else {
          summary = chat.summaries.isNotEmpty ? chat.summaries.last.content : null;
        }

        final systemContent = await PromptRenderer.getNovelSystemContent(
          settings: settings,
          chat: chat,
          novel: session.novel,
          currentLocation: location,
          summary: summary,
          lang: lang,
          rumors: session.rumors.trim(),
        );

        final formattedMessages = <Map<String, String>>[
          {'role': 'system', 'content': systemContent},
          if (lastAssistantText != null && lastAssistantText.trim().isNotEmpty)
            {
              'role': 'assistant',
              'content': PromptRenderer.renderMessage(
                lastAssistantText,
                charName: chat.char.name,
                userName: session.userCard?.name ?? 'User',
              ),
            },
          {'role': 'user', 'content': transitionNote},
        ];

        isAiTyping = true;
        final chatModel = await _settingsRepository.getActiveModel(ModelType.chat, settings);
        unawaited(
          _generationService.requestAiResponse(
            chatId: chat.id,
            charId: chat.char.id,
            settings: settings,
            model: chatModel,
            formattedMessages: formattedMessages,
            isNew: true,
            parentId: noteId,
            lastActiveMsgId: null,
            lang: lang,
          ),
        );
      } catch (e, st) {
        AppLogger.error('Add char transition error', error: e, stackTrace: st);
      }
    }

    emit(
      NovelLoadSuccessState(
        sessionId: session.id,
        chatId: chatId,
        char: char,
        userCard: session.userCard,
        messages: messages.isNotEmpty && char != null
            ? getActiveMessages(messages, char, session.userCard)
            : [],
        location: location,
        allLocations: session.novel.locations,
        voice: chat?.voice,
        soundFeatureAvailable: false,
        isAiTyping: isAiTyping,
        lockMessageDate: session.locationEnterAt,
        targetLocationId: null,
      ),
    );
  }

  Future<void> _onMoveToLocation(MoveToLocationEvent event, Emitter<NovelState> emit) async {
    if (state is! NovelLoadSuccessState) return;
    var currentState = state as NovelLoadSuccessState;
    if (currentState.isAiTyping) return;

    currentState = currentState.copyWith(targetLocationId: event.targetLocationId);
    emit(currentState);

    try {
      final targetLocation = await _novelRepository.getLocationById(event.targetLocationId);
      final session = await _novelRepository.getSessionById(currentState.sessionId);
      if (targetLocation == null || session == null) {
        throw Exception('Location or session not found');
      }

      final settings = await _settingsRepository.getSettings();
      final currentChar = currentState.char;
      final isNarrator = currentChar == null || currentChar.type == CharType.novelNarrator;
      final isHomeLocation = !isNarrator && currentState.location.character?.id == currentChar.id;
      final takingCharAlong = event.isInviteChar && isHomeLocation;

      String? carriedSummary;
      String? lastAssistantText;
      String? transitionNote;

      if (currentState.chatId != null) {
        final oldChat = await _chatRepository.getChatById(currentState.chatId!);

        if (currentState.location.isPublic) {
          unawaited(
            _runBackgroundRumors(
              session: session,
              location: currentState.location,
              allMessages: List.of(oldChat.messages),
              afterMessageDate: currentState.lockMessageDate,

              charName: oldChat.char.name,
              userName: oldChat.userCard?.name ?? 'User',
              settings: settings,
            ),
          );
        }

        if (takingCharAlong) {
          final userName = currentState.userCard?.name ?? 'User';
          lastAssistantText = oldChat.messages
              .where((m) => m.isActive && m.role == MessageRole.assistant)
              .lastOrNull
              ?.content;

          carriedSummary = await _summarizeChat(oldChat, settings, onlyMessages: false);

          if (carriedSummary.isNotEmpty) {
            final i = oldChat.messages.lastIndexWhere((m) => m.role != MessageRole.assistant);
            if (i >= 0) {
              await _chatRepository.addSummary(oldChat.id, oldChat.messages[i].id, carriedSummary);
            }
          }

          transitionNote = event.getMoveToMessage(
            user: userName,
            char: currentChar.name,
            location: targetLocation.title,
          );
        }
      }

      await _enterLocation(
        takingCharAlong ? currentChar.id : null,
        session,
        targetLocation.id,
        event.lang,
        emit,
        transitionNote: transitionNote,
        carriedSummary: carriedSummary,
        lastAssistantText: lastAssistantText,
        fromId: currentState.location.id,
      );
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.load, error: e, stackTrace: st));
      emit(currentState.copyWith(targetLocationId: null));
    }
  }

  Future<void> _onReturnFromGuestLocation(
    ReturnFromGuestLocationEvent event,
    Emitter<NovelState> emit,
  ) async {
    if (state is! NovelLoadSuccessState) return;
    var currentState = state as NovelLoadSuccessState;
    if (currentState.isAiTyping) return;

    try {
      final currentChar = currentState.char;
      final chatId = currentState.chatId;
      if (currentChar == null || chatId == null) throw Exception('Incorrect char or chat');

      final homeLocation = currentState.allLocations
          .where((l) => l.character?.id == currentChar.id)
          .firstOrNull;
      if (homeLocation == null) throw Exception('Home location not found.');

      currentState = currentState.copyWith(targetLocationId: homeLocation.id);
      emit(currentState);

      final session = await _novelRepository.getSessionById(currentState.sessionId);
      if (session == null) throw Exception('Session not found');

      final settings = await _settingsRepository.getSettings();
      final oldChat = await _chatRepository.getChatById(chatId);
      final userName = currentState.userCard?.name ?? 'User';

      if (currentState.location.isPublic) {
        unawaited(
          _runBackgroundRumors(
            session: session,
            location: currentState.location,
            allMessages: List.of(oldChat.messages),
            afterMessageDate: currentState.lockMessageDate,
            charName: oldChat.char.name,
            userName: oldChat.userCard?.name ?? 'User',
            settings: settings,
          ),
        );
      }

      final lastAssistantText = oldChat.messages
          .where((m) => m.isActive && m.role == MessageRole.assistant)
          .lastOrNull
          ?.content;

      final guestSummary = await _summarizeChat(oldChat, settings, onlyMessages: true);

      final returnNote = guestSummary.isNotEmpty
          ? event.getReturnToMessage(
              user: userName,
              char: currentChar.name,
              guestLocation: currentState.location.title,
              mainLocation: homeLocation.title,
              guestSummary: guestSummary,
            )
          : event.getReturnToMessageEmpty(
              char: currentChar.name,
              user: userName,
              location: currentState.location.title,
            );

      await _chatRepository.deleteChat(oldChat.id);

      await _enterLocation(
        null,
        session,
        homeLocation.id,
        event.lang,
        emit,
        transitionNote: returnNote,
        lastAssistantText: lastAssistantText,
        fromId: currentState.location.id,
      );
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.load, error: e, stackTrace: st));
      emit(currentState.copyWith(targetLocationId: null));
    }
  }

  Future<String> _summarizeChat(
    Chat oldChat,
    SettingsBase settings, {
    bool onlyMessages = false,
  }) async {
    try {
      final lastSummary = !onlyMessages && oldChat.summaries.isNotEmpty
          ? oldChat.summaries.last
          : null;
      final List<Message> activeMessages = oldChat.messages.where((m) => m.isActive).toList();
      final List<Message> messagesToSummary = <Message>[];
      for (final msg in activeMessages.reversed) {
        if (lastSummary == null || msg.id > lastSummary.id) {
          messagesToSummary.insert(0, msg);
        }
      }

      // Skip if greeting only.
      if (messagesToSummary.where((m) => m.role == MessageRole.user).isEmpty) return '';

      if (messagesToSummary.isNotEmpty) {
        final model = await _settingsRepository.getActiveModel(ModelType.chat, settings);
        return await _generationService.getChatSummary(
          messagesToSummary,
          settings,
          model,
          userName: oldChat.userCard?.name ?? 'User',
          charName: oldChat.char.name,
          lastSummary: lastSummary?.content,
        );
      }
    } catch (e, st) {
      AppLogger.error('Failed _summarizeChat', error: e, stackTrace: st);
    }

    return '';
  }

  Future<void> _runBackgroundRumors({
    required NovelSession session,
    required NovelLocation location,
    required List<Message> allMessages,
    required DateTime? afterMessageDate,
    required String charName,
    required String userName,
    required SettingsBase settings,
  }) async {
    final messages = afterMessageDate != null
        ? allMessages.where(
            (m) =>
                !m.createdAt.isBefore(afterMessageDate) &&
                (m.role == MessageRole.user || m.role == MessageRole.assistant),
          )
        : allMessages;
    final newLines = messages
        .map((m) {
          final speaker = m.role == MessageRole.user ? userName : charName;
          final text = PromptRenderer.renderMessage(
            m.content,
            charName: charName,
            userName: userName,
          );
          return '[$speaker]: $text';
        })
        .join('\n\n');

    if (newLines.trim().isEmpty) return;

    backgroundTasksCount.value++;
    try {
      final freshSession = await _novelRepository.getSessionById(session.id) ?? session;
      final existingRumors = freshSession.rumors.trim();

      final prompt = DefaultSettings.rumorsPrompt
          .replaceAll('{{location}}', location.title)
          .replaceFirst(
            '{{existing_rumors}}',
            existingRumors.isNotEmpty ? existingRumors : 'None yet.',
          )
          .replaceFirst('{{new_messages}}', newLines);

      final model = await _settingsRepository.getActiveModel(ModelType.chat, settings);
      final stream = _client.sendMessage(
        settings: settings,
        model: model,
        messages: [
          {'role': 'user', 'content': prompt},
        ],
      );

      var result = '';
      await for (final token in stream) {
        result += token;
      }

      final cleaned = result.trim();
      debugPrint('RUMORS RESULT: $cleaned');
      if (cleaned.isEmpty || cleaned.toUpperCase() == 'NONE') return;

      await _novelRepository.updateSessionRumors(session.id, cleaned);
    } catch (e, st) {
      AppLogger.error('Failed to update rumors', error: e, stackTrace: st);
    } finally {
      if (!isClosed) {
        backgroundTasksCount.value--;
      }
    }
  }

  // void _onRecordedUserMessage(RecordedUserMessageEvent event, Emitter<NovelState> emit) async {
  //   if (state is! NovelLoadSuccessState) return;
  //   var currentState = state as NovelLoadSuccessState;
  //   if (!currentState.soundFeatureAvailable) return;
  //
  //   currentState = currentState.copyWith(isRecognizing: true);
  //   sttTool ??= GetIt.instance.get<STTTool>();
  //   emit(currentState);
  //   final text = await sttTool!.recognize(event.samples);
  //   if (text != null) {
  //     emit(ChatRecordSuccessState(text: text));
  //   } else {
  //     _notification.add(
  //       ErrorOccurredEvent(type: ErrType.recognize, error: AppException('Recognize error')),
  //     );
  //   }
  //   emit(currentState.copyWith(isRecognizing: false));
  // }

  // Future<void> _onCheckOrCreateVirtualChat(
  //   int charId,
  //   String lang,
  //   Emitter<NovelState> emit,
  //   bool onFallback,
  // ) async {
  //   bool soundFeatureAvailable = false;
  //   try {
  //     soundFeatureAvailable = await FileTool.checkModelFiles();
  //     if (soundFeatureAvailable) {
  //       _ttsPlayerService ??= GetIt.instance.get();
  //     } else {
  //       _ttsPlayerService = null;
  //     }
  //   } catch (_) {}
  //
  //   try {
  //     final Chat? existingChat = await _repository.getActiveChatByCharId(charId);
  //
  //     if (existingChat != null) {
  //       final title = existingChat.title.isNotEmpty
  //           ? existingChat.title
  //           : existingChat.char.titleName;
  //       emit(
  //         ChatLoadedState(
  //           chatId: existingChat.id,
  //           title: title,
  //           char: existingChat.char,
  //           background: existingChat.background ?? existingChat.char.background,
  //           voice: existingChat.voice,
  //           messages: _getChatActiveMV(
  //             existingChat.messages,
  //             existingChat.char,
  //             existingChat.userCard,
  //           ),
  //           userCard: existingChat.userCard,
  //           summary: existingChat.summaries.lastOrNull?.content ?? '',
  //           soundFeatureAvailable: soundFeatureAvailable,
  //         ),
  //       );
  //
  //       if (onFallback) {
  //         _notification.add(ErrorOccurredEvent(type: ErrType.loadChatHistory, error: null));
  //       }
  //
  //       return;
  //     }
  //   } catch (e, st) {
  //     AppLogger.error('getChatById error', error: e, stackTrace: st);
  //     onFallback = true;
  //   }
  //
  //   try {
  //     final char = await _charactersRepository.getCharacterById(charId);
  //     if (char == null) {
  //       emit(NovelErrorState(ErrType.loadChat, 'Character not found'));
  //       return;
  //     }
  //
  //     UserCard? defaultUserCard;
  //     try {
  //       defaultUserCard = await _userCardsRepository.getDefaultUserCard();
  //     } catch (e, st) {
  //       AppLogger.error('Failed to load user card', error: e, stackTrace: st);
  //     }
  //
  //     emit(
  //       ChatLoadedState(
  //         chatId: Consts.chatTmp,
  //         title: char.titleName,
  //         char: char,
  //         background: char.background,
  //         userCard: defaultUserCard,
  //         summary: '',
  //         messages: [
  //           if (char.greeting.trim().isNotEmpty)
  //             MessageView.fromMessage(
  //               _getTempGreeting(char, lang: lang),
  //               char.name,
  //               defaultUserCard?.name ?? defUser,
  //               1,
  //               1,
  //             ),
  //         ],
  //         soundFeatureAvailable: soundFeatureAvailable,
  //       ),
  //     );
  //
  //     if (onFallback) {
  //       _notification.add(ErrorOccurredEvent(type: ErrType.loadChat, error: null));
  //     }
  //   } catch (e, st) {
  //     _notification.add(ErrorOccurredEvent(type: ErrType.loadCharacter, error: e, stackTrace: st));
  //     emit(NovelErrorState(ErrType.loadChat, e));
  //   }
  // }
  //
  void _onEditMessage(EditMessageEvent event, Emitter<NovelState> emit) async {
    if (state is! NovelLoadSuccessState) return;
    final currentState = state as NovelLoadSuccessState;

    try {
      final updatedChat = await chatRepository.editMessage(event.messageId, event.newContent);
      // _stopIsEqualTTS(event.messageId);
      emit(
        currentState.copyWith(
          messages: getActiveMessages(updatedChat.messages, updatedChat.char, updatedChat.userCard),
        ),
      );
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.editMessage, error: e, stackTrace: st));
      emit(currentState.copyWith());
    }
  }

  // void _onDeleteMessage(DeleteMessageEvent event, Emitter<NovelState> emit) async {
  //   if (state is! ChatLoadedState) return;
  //   final currentState = state as ChatLoadedState;
  //
  //   try {
  //     final Chat updatedChat = await _repository.deleteMessage(event.messageId);
  //
  //     final messages = _getChatActiveMV(
  //       updatedChat.messages,
  //       currentState.char,
  //       currentState.userCard,
  //     );
  //
  //     _stopNotExitedTTS(messages);
  //
  //     emit(
  //       currentState.copyWith(
  //         messages: messages,
  //         summary: updatedChat.summaries.lastOrNull?.content ?? '',
  //       ),
  //     );
  //   } catch (e, st) {
  //     _notification.add(ErrorOccurredEvent(type: ErrType.remove, error: e, stackTrace: st));
  //     emit(currentState.copyWith());
  //   }
  // }
  //
  void _onRegenerateMessage(RegenerateLastAiMessageEvent event, Emitter<NovelState> emit) async {
    if (state is! NovelLoadSuccessState) return;
    var currentState = state as NovelLoadSuccessState;

    final chatId = currentState.chatId;
    final char = currentState.char;
    if (chatId == null || char == null || currentState.messages.isEmpty) {
      return;
    }

    try {
      final updatedMessages = List<Message>.from(currentState.messages);
      //_stopIsEqualTTS(event.messageId);

      emit(
        currentState.copyWith(
          messages: getActiveMessages(updatedMessages, char, currentState.userCard),
          isAiTyping: true,
        ),
      );

      final settings = await settingsRepository.getSettings();
      final session = await _novelRepository.getSessionById(currentState.sessionId);
      if (session == null) throw Exception('Session not found');

      await regenerateMessage(
        chatId,
        event.messageId,
        settings,
        event.lang,
        (chat, summary) => PromptRenderer.getNovelSystemContent(
          settings: settings,
          chat: chat,
          novel: session.novel,
          currentLocation: currentState.location,
          summary: summary,
          lang: event.lang,
          rumors: session.rumors.trim(),
        ),
        () => event.loreActive ? [] : [],
      );
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.regenerate, error: e, stackTrace: st));
      emit(currentState.copyWith());
    }
  }

  void _onSwitchMessageBranch(SwitchMessageBranchEvent event, Emitter<NovelState> emit) async {
    if (state is! NovelLoadSuccessState) return;
    final currentState = state as NovelLoadSuccessState;
    try {
      final Chat updatedChat = await chatRepository.switchMessageBranch(
        event.messageId,
        event.direction,
      );

      final messages = getActiveMessages(
        updatedChat.messages,
        updatedChat.char,
        updatedChat.userCard,
      );

      //_stopNotExitedTTS(messages);

      emit(currentState.copyWith(messages: messages));
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.switchMessage, error: e, stackTrace: st));
      emit(currentState.copyWith());
    }
  }

  void _onSendUserMessage(SendUserMessageEvent event, Emitter<NovelState> emit) async {
    if (state is! NovelLoadSuccessState) return;
    final currentState = state as NovelLoadSuccessState;
    var activeChatId = currentState.chatId;
    if (activeChatId == null) return;

    final imageFile = currentState.selectedImageFile;
    String localDisplayContent = event.text;
    String? imagePath;
    try {
      if (imageFile != null) {
        imagePath = await FileTool.saveAttachment(imageFile);

        final String markdownTag = MessageTags.imgTemplate.replaceFirst(
          MessageTags.urlMarker,
          imagePath,
        );

        if (localDisplayContent.contains(MessageTags.img)) {
          localDisplayContent = localDisplayContent.replaceFirst(MessageTags.img, markdownTag);
        } else {
          localDisplayContent = "$localDisplayContent\n$markdownTag";
        }
      }
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.image, error: e, stackTrace: st));
    }
    try {
      final updatedMessages = currentState.messages;

      var updatedState = currentState.copyWith(
        messages: updatedMessages,
        isAiTyping: true,
        selectedImageFile: null,
        isResetImage: true,
      );
      emit(updatedState);

      final settings = await _settingsRepository.getSettings();

      final session = await _novelRepository.getSessionById(currentState.sessionId);
      if (session == null) throw Exception('Session not found');

      await sendMessage(
        activeChatId,
        event.text,
        settings,
        event.lang,
        (chat, summary) => PromptRenderer.getNovelSystemContent(
          settings: settings,
          chat: chat,
          novel: session.novel,
          currentLocation: currentState.location,
          summary: summary,
          lang: event.lang,
          rumors: session.rumors.trim(),
        ),
        () => event.loreActive ? [] : [],
        imageFile,
        imagePath,
      );
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.sendMessage, error: e, stackTrace: st));
      emit(NovelErrorState(ErrType.sendMessage, '', lastUserMessage: event.text));
      emit(currentState.copyWith(isAiTyping: false, selectedImageFile: imageFile));
    }
  }

  // Future<Map<String, String>?> _getLoreMessage(
  //   Chat chat,
  //   SettingsBase settings,
  //   String text,
  // ) async {
  //   try {
  //     final lorebooks = chat.char.lorebooks;
  //     if (lorebooks.isNotEmpty && text.length >= DefaultSettings.minLenForLore) {
  //       final model = await _settingsRepository.getActiveModel(ModelType.embedding, settings);
  //       String? loreContent;
  //       final queryVectors = await _client.getEmbeddings(
  //         texts: [text],
  //         settings: settings,
  //         model: model,
  //       );
  //       final queryVector = queryVectors[0];
  //       if (queryVector.isNotEmpty) {
  //         for (final book in lorebooks) {
  //           if (!_loreVectors.containsKey(book.id)) {
  //             _loreVectors[book.id] = await _loreVectorStorage.loadVectors(book.id);
  //           }
  //           final vectors = _loreVectors[book.id]!;
  //           if (vectors.isNotEmpty) {
  //             final searchRes = _loreSearchService.findRelevantLore(
  //               userInput: text,
  //               entriesText: book.getEntriesTexts(),
  //               allVectors: vectors,
  //               queryVector: queryVector,
  //             );
  //
  //             if (searchRes.isNotEmpty) {
  //               loreContent = loreContent == null ? searchRes : '$loreContent\n\n$searchRes';
  //             }
  //           }
  //         }
  //       }
  //
  //       if (loreContent != null && loreContent.isNotEmpty) {
  //         return {"role": "system", "content": loreContent};
  //       }
  //
  //       return null;
  //     }
  //     // ignore: empty_catches
  //   } catch (e) {}
  //   return null;
  // }

  void _onReceivedAiToken(ReceivedAiTokenEvent event, Emitter<NovelState> emit) async {
    if (state is! NovelLoadSuccessState) return;
    final currentState = state as NovelLoadSuccessState;
    final message = event.message;

    if (currentState.chatId != message.chatId || currentState.char == null) return;

    if (message.status == MessageStatus.completed) {
      try {
        final chat = await _chatRepository.getChatById(currentState.chatId!);
        //_playTTS(message.messageId, message.token, chat.voice, true);
        emit(
          currentState.copyWith(
            messages: getActiveMessages(chat.messages, chat.char, chat.userCard),
            isAiTyping: false,
          ),
        );
      } catch (e, st) {
        _notification.add(ErrorOccurredEvent(type: ErrType.loadChat, error: e, stackTrace: st));
        emit(NovelErrorState(ErrType.loadChat, e));
      }
    } else {
      final updatedMessages = List<Message>.from(currentState.messages);
      if (message.token.isNotEmpty) {
        final lastIndex = updatedMessages.length - 1;
        final lastMessage = lastIndex >= 0 ? updatedMessages[lastIndex] : null;
        if (lastMessage != null && lastMessage.id == message.messageId) {
          updatedMessages[lastIndex] = lastMessage.copyWith(
            content: message.token,
            modelName: message.model,
          );
        } else {
          updatedMessages.add(
            Message(
              id: message.messageId,
              role: MessageRole.assistant,
              content: message.token,
              createdAt: DateTime.now(),
              modelName: message.model,
            ),
          );
        }
        //_playTTS(message.messageId, message.token, currentState.voice, false);
      }
      emit(
        currentState.copyWith(
          messages: getActiveMessages(updatedMessages, currentState.char!, currentState.userCard),
          isAiTyping: true,
        ),
      );
    }
  }

  void _onReceivedAiTokenError(ReceivedAiTokenErrorEvent event, Emitter<NovelState> emit) async {
    if (state is! NovelLoadSuccessState) return;
    final currentState = state as NovelLoadSuccessState;
    final error = event.error;
    if (currentState.chatId != error.chatId) return;

    emit(NovelErrorState(ErrType.sendMessage, '', lastUserMessage: error.lastUserMessage));
    _notification.add(ErrorOccurredEvent(type: ErrType.sendMessage, error: event.error));

    //final player = _ttsPlayerService;
    //if (player != null) player.stop(); //just in case)

    try {
      final chat = await chatRepository.getChatById(currentState.chatId!);
      emit(
        currentState.copyWith(
          messages: getActiveMessages(chat.messages, chat.char, chat.userCard),
          isAiTyping: false,
          selectedImageFile: error.imageFile,
        ),
      );
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.loadChat, error: e, stackTrace: st));
      emit(NovelErrorState(ErrType.loadChat, e));
    }
  }

  //
  // void _onChangeUserCard(ChangeUserCardEvent event, Emitter<NovelState> emit) async {
  //   if (state is! ChatLoadedState) return;
  //   final currentState = state as ChatLoadedState;
  //   try {
  //     if (currentState.chatId > 0) {
  //       await _repository.updateChatUserCard(currentState.chatId, event.cardId);
  //     }
  //     final card = currentState.availableCards?.firstWhere((e) => e.id == event.cardId);
  //     if (card != null) {
  //       final messages = currentState.chatId > 0
  //           ? (await _repository.getChatById(currentState.chatId)).messages
  //           : currentState.char.greeting.trim().isNotEmpty
  //           ? [_getTempGreeting(currentState.char, lang: event.lang)]
  //           : <Message>[];
  //       final updMessages = _getChatActiveMV(messages, currentState.char, card);
  //
  //       emit(currentState.copyWith(userCard: card, messages: updMessages));
  //     }
  //   } catch (e, st) {
  //     _notification.add(ErrorOccurredEvent(type: ErrType.updateCard, error: e, stackTrace: st));
  //     emit(currentState.copyWith());
  //   }
  // }
  //
  // void _onStartNewChatSession(StartNewChatSessionEvent event, Emitter<NovelState> emit) async {
  //   if (state is! ChatLoadedState) return;
  //   final currentState = state as ChatLoadedState;
  //
  //   final id = currentState.chatId;
  //   if (event.shouldDeleteCurrent && id > 0) {
  //     try {
  //       await _repository.deleteChat(id);
  //       // ignore: empty_catches
  //     } catch (e) {}
  //   }
  //   final char = currentState.char;
  //   emit(
  //     ChatLoadedState(
  //       chatId: Consts.chatTmp,
  //       char: char,
  //       title: char.titleName,
  //       background: char.background,
  //       userCard: currentState.userCard,
  //       voice: currentState.voice,
  //       summary: '',
  //       messages: [
  //         if (char.greeting.trim().isNotEmpty)
  //           MessageView.fromMessage(
  //             _getTempGreeting(char, lang: event.lang),
  //             char.name,
  //             currentState.userCard?.name ?? defUser,
  //             1,
  //             1,
  //           ),
  //       ],
  //     ),
  //   );
  // }
  //
  // Future<void> _onUpdateCharacter(UpdateCharacterEvent event, Emitter<NovelState> emit) async {
  //   if (state is! ChatLoadedState) return;
  //   final currentState = state as ChatLoadedState;
  //
  //   try {
  //     final char = await _charactersRepository.getCharacterById(currentState.char.id);
  //     if (char == null) throw Exception();
  //
  //     final messages = currentState.chatId > 0
  //         ? (await _repository.getChatById(currentState.chatId)).messages
  //         : currentState.char.greeting.trim().isNotEmpty
  //         ? [_getTempGreeting(currentState.char, lang: event.lang)]
  //         : <Message>[];
  //     final updMessages = _getChatActiveMV(messages, char, currentState.userCard);
  //
  //     emit(
  //       currentState.copyWith(
  //         char: char,
  //         background: currentState.background ?? char.background,
  //         messages: updMessages,
  //       ),
  //     );
  //   } catch (e, st) {
  //     _notification.add(ErrorOccurredEvent(type: ErrType.loadCharacter, error: e, stackTrace: st));
  //     emit(NovelErrorState(ErrType.loadChat, e));
  //   }
  // }
  //
  // void _onUpdateChatSummary(UpdateChatSummaryEvent event, Emitter<NovelState> emit) async {
  //   if (state is! ChatLoadedState) return;
  //   final currentState = state as ChatLoadedState;
  //
  //   if (currentState.chatId <= 0) return;
  //
  //   try {
  //     final Chat updatedChat = await _repository.updateChatSummary(
  //       currentState.chatId,
  //       event.newSummary,
  //     );
  //     emit(currentState.copyWith(summary: updatedChat.summaries.lastOrNull?.content ?? ''));
  //   } catch (e, st) {
  //     _notification.add(ErrorOccurredEvent(type: ErrType.saveSummary, error: e, stackTrace: st));
  //     emit(currentState.copyWith());
  //   }
  // }
  //
  // void _onSelectImage(SelectImageEvent event, Emitter<NovelState> emit) {
  //   if (state is! ChatLoadedState) return;
  //   final currentState = state as ChatLoadedState;
  //   emit(currentState.copyWith(selectedImageFile: event.fileImage, isResetImage: true));
  // }
  //
  // Future<void> _onChangeVoiceEvent(ChatChangeVoiceEvent event, Emitter<NovelState> emit) async {
  //   if (state is! ChatLoadedState) return;
  //   final currentState = state as ChatLoadedState;
  //
  //   try {
  //     if (currentState.chatId > 0) {
  //       await _repository.changeVoice(currentState.chatId, event.voice);
  //     }
  //   } catch (e, st) {
  //     _notification.add(ErrorOccurredEvent(type: ErrType.save, error: e, stackTrace: st));
  //     emit(currentState.copyWith());
  //   }
  //
  //   emit(currentState.copyWith(voice: event.voice));
  // }
  //
  // void _playTTS(int messageId, String token, String? voice, bool completed) {
  //   final player = _ttsPlayerService;
  //   if (player != null && voice != null && player.isAutoEnabled.value) {
  //     if (completed) {
  //       if (player.onlyDialogue.value) {
  //         player.playMessage(messageId: messageId, fullText: token, voice: voice);
  //       } else {
  //         player.finishStream(realMessageId: messageId, fullText: token, voice: voice);
  //       }
  //     } else if (!player.onlyDialogue.value) {
  //       player.feedStream(tempMessageId: messageId, fullText: token, voice: voice);
  //     }
  //   }
  // }
  //
  // void _stopNotExitedTTS(List<MessageView> messages) {
  //   final player = _ttsPlayerService;
  //   if (player != null && player.activeMessageId.value != null) {
  //     final i = messages.indexWhere((e) => e.id == player.activeMessageId.value);
  //     if (i < 0) player.stop();
  //   }
  // }
  //
  // void _stopIsEqualTTS(int messageId) {
  //   final player = _ttsPlayerService;
  //   if (player != null &&
  //       player.activeMessageId.value != null &&
  //       player.activeMessageId.value == messageId) {
  //     player.stop();
  //   }
  // }
  //
  // Message _getTempGreeting(Char char, {required String lang}) {
  //   final greeting = char.type == CharType.system
  //       ? (DefCharsData().data[lang]?[Consts.defaultChar]?.greeting ?? char.greeting)
  //       : char.greeting;
  //   return Message(
  //     id: Consts.greetingTmp,
  //     role: MessageRole.assistant,
  //     content: greeting,
  //     createdAt: DateTime.now(),
  //   );
  // }
  //
  // Future<void> _onModelsDownloadedEvent(
  //   ModelsDownloadedEvent event,
  //   Emitter<NovelState> emit,
  // ) async {
  //   if (state is! ChatLoadedState) return;
  //   final currentState = state as ChatLoadedState;
  //   bool soundFeatureAvailable = false;
  //   try {
  //     soundFeatureAvailable = await FileTool.checkModelFiles();
  //     if (soundFeatureAvailable) {
  //       _ttsPlayerService ??= GetIt.instance.get();
  //     } else {
  //       _ttsPlayerService = null;
  //     }
  //   } catch (_) {}
  //   emit(currentState.copyWith(soundFeatureAvailable: soundFeatureAvailable));
  // }
  //
  // Future<void> _onChatTitleChanged(ChatTitleChangedEvent event, Emitter<NovelState> emit) async {
  //   if (state is! ChatLoadedState) return;
  //   final currentState = state as ChatLoadedState;
  //   try {
  //     if (currentState.chatId > 0) {
  //       await _repository.changeTitle(currentState.chatId, event.title);
  //     }
  //   } catch (e, st) {
  //     _notification.add(ErrorOccurredEvent(type: ErrType.save, error: e, stackTrace: st));
  //     emit(currentState.copyWith());
  //   }
  //   emit(currentState.copyWith(title: event.title));
  // }
}
