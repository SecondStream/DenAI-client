import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/application/logger.dart';
import 'package:den_ai/blocs/notify/notify_bloc.dart';
import 'package:den_ai/consts/consts.dart';
import 'package:den_ai/models/character_card.dart';
import 'package:den_ai/models/models.dart';
import 'package:den_ai/repositories/characters_repository.dart';
import 'package:den_ai/repositories/chats_repository.dart';
import 'package:den_ai/tools/character_card_tool.dart';
import 'package:den_ai/tools/file_tool.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'chat_list_event.dart';
part 'chat_list_state.dart';

class ChatsListBloc extends Bloc<ChatsListEvent, ChatsListState> {
  final ChatsRepository _repository;
  final CharactersRepository _charsRepository;
  final ChatsRepository _chatsRepository;
  final NotifyBloc _notification;

  ChatsListBloc(this._repository, this._notification, this._charsRepository, this._chatsRepository)
    : super(ChatsListInitialState()) {
    on<ChatListShownEvent>(_onShown);
    on<LoadAllChatsEvent>(_onLoadAllChats);
    on<DeleteChatEvent>(_onDeleteChat);
  }

  void _onShown(ChatListShownEvent event, Emitter<ChatsListState> emit) async {
    emit(ChatsListLoadingState());
    try {
      await _tryAddDefaultChars(event.getLocalizedChar);
      final chats = await _repository.getChats();
      emit(ChatsListLoadedState(chats));
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.loadChats, error: e, stackTrace: st));
      emit(ChatsListLoadedState([]));
    }
  }

  void _onLoadAllChats(LoadAllChatsEvent event, Emitter<ChatsListState> emit) async {
    emit(ChatsListLoadingState());
    try {
      final chats = await _repository.getChats();
      emit(ChatsListLoadedState(chats));
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.loadChats, error: e, stackTrace: st));
      emit(ChatsListLoadedState([]));
    }
  }

  void _onDeleteChat(DeleteChatEvent event, Emitter<ChatsListState> emit) async {
    if (state is! ChatsListLoadedState) return;
    final currentState = state as ChatsListLoadedState;

    try {
      await _repository.deleteChat(event.chatId);
      final updatedChats = List<ChatCard>.from(currentState.chats)
        ..removeWhere((c) => c.chat.id == event.chatId);

      emit(currentState.copyWith(chats: updatedChats));
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.deleteChat, error: e, stackTrace: st));
      emit(currentState.copyWith());
    }
  }

  Future<void> _tryAddDefaultChars(
    ImportedFromAssetsCardData? Function(String name) getLocalizedChar,
  ) async {
    try {
      final char = await _charsRepository.getSystemCharacter();
      if (char == null) {
        final charData = getLocalizedChar(Consts.defaultChar);
        if (charData != null) {
          final char = await _addCharacter(charData, CharType.system);
          await _chatsRepository.createNewChat(
            char.id,
            null,
            title: charData.chatTitle,
            voice: null,
            greeting: char.greeting.trim(),
            background: char.background,
          );
        }
      }
      final narrator = await _charsRepository.getNovelNarrator();
      if (narrator == null) {
        final charData = getLocalizedChar(Consts.novelNarrator);
        if (charData != null) {
          await _addCharacter(charData, CharType.novelNarrator);
        }
      }
    } catch (e, st) {
      AppLogger.error('Create default character error', error: e, stackTrace: st);
    }
  }

  Future<Char> _addCharacter(ImportedFromAssetsCardData charData, CharType type) async {
    String? avatarPath;
    String? backgroundPath;
    try {
      final avatar = charData.avatar != null ? await rootBundle.load(charData.avatar!) : null;
      final ext = avatar != null ? charData.avatar!.split('.').last : null;
      avatarPath = avatar != null
          ? await FileTool.saveAvatarBytes(avatar.buffer.asUint8List(), ext!)
          : null;

      final bg = charData.background != null ? await rootBundle.load(charData.background!) : null;
      final extBg = bg != null ? charData.background!.split('.').last : null;
      backgroundPath = bg != null
          ? await FileTool.saveBackgroundBytes(bg.buffer.asUint8List(), extBg!)
          : null;
    } catch (_) {}

    var hiddenPrompt = '';
    try {
      String hiddenData = charData.extensions[Consts.hiddenPromptName] ?? '';
      if (hiddenData.isNotEmpty) {
        hiddenPrompt = CharacterCardTool.fromBase64(hiddenData);
      }
    } catch (_) {}
    return _charsRepository.saveCharacter(
      name: charData.name,
      title: charData.title,
      appearance: charData.description,
      personality: charData.personality,
      scenario: charData.scenario,
      greeting: charData.greeting,
      prompt: charData.instructions,
      notes: charData.notes,
      hiddenPrompt: hiddenPrompt,
      lorebookIds: [],
      type: type,
      avatarPath: avatarPath,
      backgroundPath: backgroundPath,
    );
  }
}
