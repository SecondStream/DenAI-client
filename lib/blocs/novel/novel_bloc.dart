import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/blocs/model_download/model_download_cubit.dart';
import 'package:den_ai/blocs/notify/notify_bloc.dart';
import 'package:den_ai/clients/openai_client.dart';
import 'package:den_ai/extensions/chat_helper.dart';
import 'package:den_ai/managers/lore_vector_storage.dart';
import 'package:den_ai/models/models.dart';
import 'package:den_ai/repositories/characters_repository.dart';
import 'package:den_ai/repositories/chats_repository.dart';
import 'package:den_ai/repositories/novel_repository.dart';
import 'package:den_ai/repositories/settings_repository.dart';
import 'package:den_ai/services/lore_search_service.dart';
import 'package:den_ai/services/token_counter_service.dart';
import 'package:den_ai/tools/stt_tool.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'novel_event.dart';

part 'novel_state.dart';

class NovelBloc extends Bloc<NovelEvent, NovelState> with ChatHelper {
  static const String defUser = 'User';
  final NovelRepository _novelRepository;
  // final ChatGenerationService _generationService;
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

  NovelBloc(
    this._novelRepository,
    this._client,
    // this._generationService,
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
    // on<SendUserMessageEvent>(_onSendUserMessage);
    // on<ReceivedAiTokenEvent>(_onReceivedAiToken);
    // on<ReceivedAiTokenErrorEvent>(_onReceivedAiTokenError);
    // on<RequestUserCardsForDialogEvent>(_onRequestUserCardsForDialog);
    // on<ChangeUserCardEvent>(_onChangeUserCard);
    // on<StartNewChatSessionEvent>(_onStartNewChatSession);
    // on<SwitchMessageBranchEvent>(_onSwitchMessageBranch);
    // on<RegenerateLastAiMessageEvent>(_onRegenerateMessage);
    // on<EditMessageEvent>(_onEditMessage);
    // on<DeleteMessageEvent>(_onDeleteMessage);
    // on<UpdateChatSummaryEvent>(_onUpdateChatSummary);
    // on<SelectImageEvent>(_onSelectImage);
    // on<UpdateCharacterEvent>(_onUpdateCharacter);
    // on<RecordedUserMessageEvent>(_onRecordedUserMessage);
    // on<ChatChangeVoiceEvent>(_onChangeVoiceEvent);
    // on<ModelsDownloadedEvent>(_onModelsDownloadedEvent);
    // on<ChatTitleChangedEvent>(_onChatTitleChanged);

    // _messageSubscription = _generationService.allMessagesStream.listen(
    //   (message) => add(ReceivedAiTokenEvent(message)),
    //   onError: (e, _) {
    //     if (e is StreamMessageError) add(ReceivedAiTokenErrorEvent(e));
    //   },
    //   cancelOnError: false,
    // );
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
      final locationId = session.currentLocationId ?? (session.novel.locations.firstOrNull?.id);
      if (locationId == null) throw Exception('Not locations');

      await _enterLocation(null, session, locationId, emit);
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.load, error: e, stackTrace: st));
      emit(NovelErrorState(ErrType.load, 'Character not found'));
    }
  }

  Future<void> _enterLocation(
    CharPreview? invitedChar,
    NovelSession session,
    int locationId,
    Emitter<NovelState> emit,
  ) async {
    final location = await _novelRepository.getLocationById(locationId);
    if (location == null) throw Exception('Location not found');
    final node = await _novelRepository.enterLocation(session: session, location: location);

    Chat? chat;
    var char = invitedChar;
    if (char == null) {
      if (location.character != null) {
        char = location.character;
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
          greeting: location.greeting,
          background: location.background,
          novelSessionNodeId: node.id,
        );

        chat = await _chatRepository.getChatById(chatId);
      }
    }

    final chatId = chat?.id;
    List<MessageView> messages = (char != null && chat != null)
        ? getActiveMessages(chat.messages, char, session.userCard)
        : <MessageView>[];

    emit(
      NovelLoadSuccessState(
        chatId: chatId,
        char: char,
        messages: messages,
        location: location,
        allLocations: session.novel.locations,
        voice: chat?.voice,
        soundFeatureAvailable: false,
        isAiTyping: false,
      ),
    );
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
  // void _onEditMessage(EditMessageEvent event, Emitter<NovelState> emit) async {
  //   if (state is! ChatLoadedState) return;
  //   final currentState = state as ChatLoadedState;
  //
  //   try {
  //     final updatedChat = await _repository.editMessage(event.messageId, event.newContent);
  //     _stopIsEqualTTS(event.messageId);
  //     emit(
  //       currentState.copyWith(
  //         messages: _getChatActiveMV(updatedChat.messages, updatedChat.char, updatedChat.userCard),
  //       ),
  //     );
  //   } catch (e, st) {
  //     _notification.add(ErrorOccurredEvent(type: ErrType.editMessage, error: e, stackTrace: st));
  //     emit(currentState.copyWith());
  //   }
  // }
  //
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
  // void _onRegenerateMessage(RegenerateLastAiMessageEvent event, Emitter<NovelState> emit) async {
  //   if (state is! ChatLoadedState) return;
  //   var currentState = state as ChatLoadedState;
  //
  //   if (currentState.chatId <= 0 || currentState.messages.isEmpty) return;
  //
  //   try {
  //     final updatedMessages = List<Message>.from(currentState.messages);
  //
  //     updatedMessages.removeWhere((e) => e.id == event.messageId);
  //     updatedMessages.add(
  //       Message(
  //         id: Consts.messageTmp,
  //         role: MessageRole.assistant,
  //         content: "",
  //         createdAt: DateTime.now(),
  //       ),
  //     );
  //
  //     _stopIsEqualTTS(event.messageId);
  //
  //     emit(
  //       currentState.copyWith(
  //         messages: _getChatActiveMV(updatedMessages, currentState.char, currentState.userCard),
  //         isAiTyping: true,
  //       ),
  //     );
  //
  //     await _regenerateMessage(
  //       currentState.chatId,
  //       event.messageId,
  //       await _settingsRepository.getSettings(),
  //       event.lang,
  //       event.loreActive,
  //     );
  //   } catch (e, st) {
  //     _notification.add(ErrorOccurredEvent(type: ErrType.regenerate, error: e, stackTrace: st));
  //     emit(currentState.copyWith());
  //   }
  // }
  //
  // void _onSwitchMessageBranch(SwitchMessageBranchEvent event, Emitter<NovelState> emit) async {
  //   if (state is! ChatLoadedState) return;
  //   final currentState = state as ChatLoadedState;
  //   try {
  //     final Chat updatedChat = await _repository.switchMessageBranch(
  //       event.messageId,
  //       event.direction,
  //     );
  //
  //     final messages = _getChatActiveMV(
  //       updatedChat.messages,
  //       updatedChat.char,
  //       updatedChat.userCard,
  //     );
  //
  //     _stopNotExitedTTS(messages);
  //
  //     emit(currentState.copyWith(messages: messages));
  //   } catch (e, st) {
  //     _notification.add(ErrorOccurredEvent(type: ErrType.switchMessage, error: e, stackTrace: st));
  //     emit(currentState.copyWith());
  //   }
  // }
  //
  // void _onRequestUserCardsForDialog(
  //   RequestUserCardsForDialogEvent event,
  //   Emitter<NovelState> emit,
  // ) async {
  //   if (state is! ChatLoadedState) return;
  //   final currentState = state as ChatLoadedState;
  //   try {
  //     var cards = await _userCardsRepository.getUserCards();
  //     emit(currentState.copyWith(availableCards: cards));
  //   } catch (e, st) {
  //     _notification.add(ErrorOccurredEvent(type: ErrType.load, error: e, stackTrace: st));
  //     emit(currentState.copyWith());
  //   }
  // }
  //
  // void _onSendUserMessage(SendUserMessageEvent event, Emitter<NovelState> emit) async {
  //   if (state is! ChatLoadedState) return;
  //   final currentState = state as ChatLoadedState;
  //
  //   final imageFile = currentState.selectedImageFile;
  //   final updatedMessages = List<Message>.from(currentState.messages);
  //   String localDisplayContent = event.text;
  //   String? imagePath;
  //   try {
  //     if (imageFile != null) {
  //       imagePath = await FileTool.saveAttachment(imageFile);
  //
  //       final String markdownTag = MessageTags.imgTemplate.replaceFirst(
  //         MessageTags.urlMarker,
  //         imagePath,
  //       );
  //
  //       if (localDisplayContent.contains(MessageTags.img)) {
  //         localDisplayContent = localDisplayContent.replaceFirst(MessageTags.img, markdownTag);
  //       } else {
  //         localDisplayContent = "$localDisplayContent\n$markdownTag";
  //       }
  //     }
  //   } catch (e, st) {
  //     _notification.add(ErrorOccurredEvent(type: ErrType.image, error: e, stackTrace: st));
  //   }
  //   try {
  //     final userMessage = Message(
  //       id: -1,
  //       role: MessageRole.user,
  //       content: localDisplayContent,
  //       createdAt: DateTime.now(),
  //       imagePath: imagePath,
  //     );
  //     updatedMessages.add(userMessage);
  //
  //     updatedMessages.add(
  //       Message(
  //         id: Consts.messageTmp,
  //         role: MessageRole.assistant,
  //         content: "",
  //         createdAt: DateTime.now(),
  //       ),
  //     );
  //
  //     var updatedState = currentState.copyWith(
  //       messages: _getChatActiveMV(updatedMessages, currentState.char, currentState.userCard),
  //       isAiTyping: true,
  //       selectedImageFile: null,
  //       isResetImage: true,
  //     );
  //     emit(updatedState);
  //
  //     final settings = await _settingsRepository.getSettings();
  //     var activeChatId = currentState.chatId;
  //     if (activeChatId <= 0) {
  //       final char = updatedState.char;
  //       activeChatId = await _repository.createNewChat(
  //         char.id,
  //         updatedState.userCard?.id,
  //         title: updatedState.title,
  //         voice: updatedState.voice,
  //         greeting: char.greeting.trim().isNotEmpty
  //             ? _getTempGreeting(char, lang: event.lang).content
  //             : '',
  //         background: char.background,
  //       );
  //       updatedState = updatedState.copyWith(chatId: activeChatId);
  //       emit(updatedState);
  //     }
  //
  //     await _sendMessage(
  //       activeChatId,
  //       event.text,
  //       settings,
  //       event.lang,
  //       event.loreActive,
  //       imageFile,
  //       imagePath: imagePath,
  //     );
  //   } catch (e, st) {
  //     _notification.add(ErrorOccurredEvent(type: ErrType.sendMessage, error: e, stackTrace: st));
  //     emit(NovelErrorState(ErrType.sendMessage, '', lastUserMessage: event.text));
  //     emit(currentState.copyWith(isAiTyping: false, selectedImageFile: imageFile));
  //   }
  // }
  //
  // Future<void> _sendMessage(
  //   int chatId,
  //   String text,
  //   SettingsBase settings,
  //   String lang,
  //   bool loreActive,
  //   File? imageFile, {
  //   String? imagePath,
  // }) async {
  //   var imageError = false;
  //   try {
  //     if (imageFile != null && imagePath != null) {
  //       final model = await _settingsRepository.getActiveModel(ModelType.vision, settings);
  //       final Uint8List imageBytes = await imageFile.readAsBytes();
  //       final String base64Image = base64Encode(imageBytes);
  //       final description = await _client.describeImage(
  //         base64Image: base64Image,
  //         prompt: DefaultSettings.describeImagePrompt,
  //         model: model,
  //       );
  //
  //       final imageDescription = '${MessageTags.imgXmlStart}$description${MessageTags.imgXmlEnd}';
  //       if (text.contains(MessageTags.img)) {
  //         text = text.replaceAll(MessageTags.img, imageDescription);
  //       } else {
  //         text += '\n$imageDescription';
  //       }
  //     }
  //   } catch (e, st) {
  //     _notification.add(ErrorOccurredEvent(type: ErrType.image, error: e, stackTrace: st));
  //     imageError = true;
  //   }
  //
  //   final userMessageId = await _repository.insertMessage(
  //     chatId: chatId,
  //     role: MessageRole.user,
  //     content: text,
  //     imagePath: imageError ? null : imagePath,
  //   );
  //   final chat = await _repository.getChatById(chatId);
  //   final String? latestSummaryContent =
  //       chat.summaries.isNotEmpty && chat.summaries.last.content.trim().isNotEmpty
  //       ? chat.summaries.last.content.trim()
  //       : null;
  //   final systemContent = PromptRenderer.getSystemContent(
  //     settings: settings,
  //     chat: chat,
  //     summary: latestSummaryContent,
  //     lang: lang,
  //   );
  //
  //   final messages = await _getMessages(chat, systemContent, settings, text, loreActive);
  //   final model = await _settingsRepository.getActiveModel(ModelType.chat, settings);
  //
  //   unawaited(
  //     _generationService.requestAiResponse(
  //       chatId: chat.id,
  //       charId: chat.char.id,
  //       settings: settings,
  //       model: model,
  //       formattedMessages: messages,
  //       isNew: true,
  //       parentId: userMessageId,
  //       lastActiveMsgId: null,
  //       lastUserTextForError: text,
  //       lastUserImageForError: imageError ? null : imageFile,
  //       lang: lang,
  //     ),
  //   );
  // }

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
  //
  // Future<void> _regenerateMessage(
  //   int chatId,
  //   int messageId,
  //   SettingsBase settings,
  //   String lang,
  //   bool loreActive,
  // ) async {
  //   await _repository.updateMessageActivity(messageId, false);
  //   final chat = await _repository.getChatById(chatId);
  //   final message = chat.messages.firstWhere((e) => e.id == messageId);
  //   final String? latestSummaryContent =
  //       chat.summaries.isNotEmpty && chat.summaries.last.content.trim().isNotEmpty
  //       ? chat.summaries.last.content.trim()
  //       : null;
  //   final systemContent = PromptRenderer.getSystemContent(
  //     settings: settings,
  //     chat: chat,
  //     summary: latestSummaryContent,
  //     lang: lang,
  //   );
  //
  //   final userMessageText = message.parentId != null
  //       ? chat.messages.firstWhere((e) => e.id == message.parentId!).content
  //       : '';
  //   final messages = await _getMessages(chat, systemContent, settings, userMessageText, loreActive);
  //   final model = await _settingsRepository.getActiveModel(ModelType.chat, settings);
  //   unawaited(
  //     _generationService.requestAiResponse(
  //       chatId: chat.id,
  //       charId: chat.char.id,
  //       settings: settings,
  //       model: model,
  //       formattedMessages: messages,
  //       isNew: false,
  //       parentId: message.parentId,
  //       lastActiveMsgId: message.id,
  //       lang: lang,
  //     ),
  //   );
  // }
  //
  // Future<List<Map<String, String>>> _getMessages(
  //   Chat chat,
  //   String systemContent,
  //   SettingsBase settings,
  //   String userText,
  //   bool loreActive,
  // ) async {
  //   var accumulatedTokens =
  //       (await _calculateTokens(systemContent, settings)) +
  //       TokenLimits.templateTokens * 2 +
  //       TokenLimits.summaryTokens;
  //
  //   final loreMessage = loreActive ? await _getLoreMessage(chat, settings, userText) : null;
  //   if (loreMessage != null) {
  //     accumulatedTokens +=
  //         await _calculateTokens(loreMessage['content'] ?? '', settings) +
  //         TokenLimits.templateTokens;
  //   }
  //
  //   final messages = <Map<String, String>>[
  //     {'role': 'system', 'content': systemContent},
  //   ];
  //   if (accumulatedTokens < settings.maxContextTokens) {
  //     for (var i = chat.messages.length - 1; i >= 0; --i) {
  //       var msg = chat.messages[i];
  //       if (msg.isActive) {
  //         final content = PromptRenderer.renderMessage(
  //           msg.content,
  //           charName: chat.char.name,
  //           userName: chat.userCard?.name ?? 'User',
  //         );
  //         accumulatedTokens +=
  //             (await _calculateTokens(content, settings)) + TokenLimits.templateTokens;
  //         if (accumulatedTokens < settings.maxContextTokens) {
  //           messages.insert(1, {'role': msg.role.name, 'content': content});
  //         } else {
  //           break;
  //         }
  //       }
  //     }
  //   }
  //
  //   if (loreMessage != null) {
  //     final targetIndex = math.max(1, messages.length - 2);
  //     messages.insert(targetIndex, loreMessage);
  //   }
  //
  //   return messages;
  // }
  //
  // Future<int> _calculateTokens(String text, SettingsBase settings) async {
  //   final tokens = await _tokenCounterService.countTokens(
  //     text: text,
  //     tokenizerPath: settings.tokenizerPath,
  //   );
  //   return tokens;
  // }
  //
  // List<MessageView> _getChatActiveMV(List<Message> messages, Char char, UserCard? user) {
  //   final Map<int, List<Message>> byParent = {};
  //   for (final msg in messages) {
  //     var list = byParent[msg.parentId ?? -1];
  //     list ??= byParent[msg.parentId ?? -1] = <Message>[];
  //     list.add(msg);
  //   }
  //
  //   final messageViews = <MessageView>[];
  //   for (final msg in messages) {
  //     if (msg.isActive) {
  //       messageViews.add(
  //         MessageView.fromMessage(
  //           msg,
  //           char.name,
  //           user?.name ?? 'User',
  //           msg.parentId != null ? byParent[msg.parentId]?.length ?? 1 : 1,
  //           msg.parentId != null ? (byParent[msg.parentId]?.indexOf(msg) ?? 0) + 1 : 1,
  //         ),
  //       );
  //     }
  //   }
  //
  //   return messageViews;
  // }
  //
  // void _onReceivedAiToken(ReceivedAiTokenEvent event, Emitter<NovelState> emit) async {
  //   if (state is! ChatLoadedState) return;
  //   final currentState = state as ChatLoadedState;
  //   final message = event.message;
  //
  //   if (currentState.chatId != message.chatId) return;
  //
  //   if (message.status == MessageStatus.completed) {
  //     try {
  //       final chat = await _repository.getChatById(currentState.chatId);
  //       _playTTS(message.messageId, message.token, chat.voice, true);
  //       emit(
  //         currentState.copyWith(
  //           messages: _getChatActiveMV(chat.messages, chat.char, chat.userCard),
  //           summary: chat.summaries.lastOrNull?.content ?? '',
  //           isAiTyping: false,
  //         ),
  //       );
  //     } catch (e, st) {
  //       _notification.add(ErrorOccurredEvent(type: ErrType.loadChat, error: e, stackTrace: st));
  //       emit(NovelErrorState(ErrType.loadChat, e));
  //     }
  //   } else {
  //     final updatedMessages = List<Message>.from(currentState.messages);
  //     final lastIndex = updatedMessages.length - 1;
  //     final lastMessage = updatedMessages[lastIndex];
  //     if (lastMessage.id == message.messageId) {
  //       updatedMessages[lastIndex] = lastMessage.copyWith(
  //         content: message.token,
  //         modelName: message.model,
  //       );
  //     } else {
  //       updatedMessages.add(
  //         Message(
  //           id: message.messageId,
  //           role: MessageRole.assistant,
  //           content: message.token,
  //           createdAt: DateTime.now(),
  //           modelName: message.model,
  //         ),
  //       );
  //     }
  //     _playTTS(message.messageId, message.token, currentState.voice, false);
  //     emit(
  //       currentState.copyWith(
  //         messages: _getChatActiveMV(updatedMessages, currentState.char, currentState.userCard),
  //         isAiTyping: true,
  //       ),
  //     );
  //   }
  // }
  //
  // void _onReceivedAiTokenError(ReceivedAiTokenErrorEvent event, Emitter<NovelState> emit) async {
  //   if (state is! ChatLoadedState) return;
  //   final currentState = state as ChatLoadedState;
  //   final error = event.error;
  //   if (currentState.chatId != error.chatId) return;
  //
  //   emit(NovelErrorState(ErrType.sendMessage, '', lastUserMessage: error.lastUserMessage));
  //   _notification.add(ErrorOccurredEvent(type: ErrType.sendMessage, error: event.error));
  //
  //   final player = _ttsPlayerService;
  //   if (player != null) player.stop(); //just in case)
  //
  //   try {
  //     final chat = await _repository.getChatById(currentState.chatId);
  //     emit(
  //       currentState.copyWith(
  //         messages: _getChatActiveMV(chat.messages, chat.char, chat.userCard),
  //         isAiTyping: false,
  //         selectedImageFile: error.imageFile,
  //         summary: chat.summaries.lastOrNull?.content ?? '',
  //       ),
  //     );
  //   } catch (e, st) {
  //     _notification.add(ErrorOccurredEvent(type: ErrType.loadChat, error: e, stackTrace: st));
  //     emit(NovelErrorState(ErrType.loadChat, e));
  //   }
  // }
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
