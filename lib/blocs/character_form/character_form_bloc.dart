import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'package:den_ai/application/env.dart';
import 'package:den_ai/application/logger.dart';
import 'package:den_ai/blocs/notify/notify_bloc.dart';
import 'package:den_ai/clients/openai_client.dart';
import 'package:den_ai/consts/consts.dart';
import 'package:den_ai/managers/lore_vector_storage.dart';
import 'package:den_ai/repositories/lorebooks_repository.dart';
import 'package:den_ai/repositories/settings_repository.dart';
import 'package:den_ai/repositories/user_cards_repository.dart';
import 'package:den_ai/tools/character_card_tool.dart';
import 'package:den_ai/tools/file_tool.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/models/models.dart';
import 'package:den_ai/repositories/characters_repository.dart';

part 'character_form_event.dart';

part 'character_form_state.dart';

class CharacterFormBloc extends Bloc<CharacterFormEvent, CharacterFormState> {
  final CharactersRepository _repository;
  final LorebooksRepository _loreRepository;
  final SettingsRepository _settingsRepository;
  final UserCardsRepository _userCardRepository;
  final OpenAIClient _client;
  final LoreVectorStorage _vectorStorage;
  final NotifyBloc _notification;

  CharacterFormBloc(
    this._repository,
    this._loreRepository,
    this._settingsRepository,
    this._userCardRepository,
    this._client,
    this._vectorStorage,
    this._notification,
  ) : super(CharacterFormInitialState()) {
    on<SubmitCharacterFormEvent>(_onSubmitForm);
    on<DeleteCharacterEvent>(_onDeleteCharacter);
    on<InitCharacterFormEvent>(_onInitCharacterForm);
    on<SelectedCardEvent>(_onSelectedCard);
    on<ExportCardEvent>(_onExportCard);
  }

  Future<void> _onInitCharacterForm(
    InitCharacterFormEvent event,
    Emitter<CharacterFormState> emit,
  ) async {
    emit(CharacterFormLoadingState());
    try {
      List<Lorebook> allLorebooks = [];
      try {
        allLorebooks = await _loreRepository.getAllLorebooks();
      } catch (e, st) {
        AppLogger.error('getAllLorebooks', error: e, stackTrace: st);
      }
      Char? char;
      List<int> selectedIds = [];
      if (event.characterId != null) {
        char = await _repository.getCharacterById(event.characterId!);
        selectedIds = char?.lorebooks.map((b) => b.id).toList() ?? [];
      }
      emit(
        CharacterFormLoadedState(
          character: char,
          allLorebooks: allLorebooks,
          selectedLorebookIds: selectedIds,
        ),
      );
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.loadCharacter, error: e, stackTrace: st));
      emit(CharacterFormLoadedState(allLorebooks: [], selectedLorebookIds: []));
    }
  }

  Future<void> _onSelectedCard(SelectedCardEvent event, Emitter<CharacterFormState> emit) async {
    final currentState = state;
    if (currentState is! CharacterFormLoadedState) return;

    emit(CharacterFormLoadingState());

    try {
      final bytes = await event.card.readAsBytes();
      final (importedData, isPng) = CharacterCardTool.importCard(bytes);

      if (importedData == null) {
        throw Exception('Failed to parse the character card');
      }

      String? localAvatarPath = isPng ? await FileTool.saveAvatar(event.card) : null;
      final bookIds = <int>[];

      if (event.loreActive) {
        try {
          final booksToImport = importedData.lorebooks.take(3);

          for (final book in booksToImport) {
            final List<String> entryTexts = book.entries
                .map((e) => '${e.title}\n${e.content}')
                .where((content) => content.isNotEmpty)
                .toList();

            List<List<double>> embeddings = [];

            if (entryTexts.isNotEmpty) {
              final settings = await _settingsRepository.getSettings();
              final model = await _settingsRepository.getActiveModel(ModelType.embedding, settings);
              embeddings = await _client.getEmbeddings(
                texts: entryTexts,
                settings: settings,
                model: model,
              );
            }

            final Lorebook newBook = await _loreRepository.saveLorebook(
              name: book.name,
              about: book.description,
            );

            Lorebook? updatedBook;
            for (final entry in book.entries) {
              (updatedBook, _) = await _loreRepository.saveLoreEntry(
                null,
                newBook.id,
                entry.title,
                entry.content,
              );
            }

            if (updatedBook != null && embeddings.isNotEmpty) {
              _vectorStorage.saveVectors(updatedBook.id, embeddings);
            }

            bookIds.add(newBook.id);
          }
        } catch (e, st) {
          AppLogger.error('Import character card', error: e, stackTrace: st);
        }
      }

      var hiddenPrompt = '';
      try {
        String hiddenData = importedData.extensions[Consts.hiddenPromptName] ?? '';
        if (hiddenData.isNotEmpty) {
          hiddenPrompt = CharacterCardTool.fromBase64(hiddenData);
        }
      } catch (_) {}

      final Char newChar = await _repository.saveCharacter(
        id: currentState.character?.id,
        name: importedData.name,
        title: importedData.title,
        avatarPath: localAvatarPath,
        appearance: importedData.description,
        personality: importedData.personality,
        scenario: importedData.scenario,
        greeting: importedData.greeting,
        prompt: importedData.instructions,
        notes: importedData.notes,
        hiddenPrompt: hiddenPrompt,
        lorebookIds: bookIds,
        cropData: null,
      );

      emit(CharacterFormSuccessState(newChar));
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.loadCharacter, error: e, stackTrace: st));
      emit(currentState.copy());
    }
  }

  void _onSubmitForm(SubmitCharacterFormEvent event, Emitter<CharacterFormState> emit) async {
    final currentState = state;
    if (currentState is! CharacterFormLoadedState) return;
    emit(CharacterFormLoadingState());
    try {
      String? avatarPath;
      String? backgroundPath;
      if (event.avatarFile != null) {
        avatarPath = await FileTool.saveAvatar(event.avatarFile!);
      }
      if (event.backgroundFile != null) {
        backgroundPath = await FileTool.saveBackground(event.backgroundFile!);
      }

      final char = event.id != null ? await _repository.getCharacterById(event.id!) : null;

      final Map<String, String?> processedSprites = {};
      for (final entry in event.spriteFiles.entries) {
        final file = entry.value;
        processedSprites[entry.key] = file != null ? await FileTool.saveSprite(file) : null;
      }

      final savedChar = await _repository.saveCharacter(
        id: event.id,
        name: event.name,
        title: event.title,
        appearance: event.appearance,
        personality: event.personality,
        scenario: event.scenario,
        greeting: event.greeting,
        prompt: event.prompt,
        notes: event.notes,
        hiddenPrompt: event.hiddenPrompt,
        avatarPath: avatarPath,
        cropData: event.cropData,
        backgroundPath: backgroundPath,
        lorebookIds: event.lorebookIds,
        spritePaths: processedSprites
      );

      if (char != null) {
        try {
          final deletedImages = <String?>[];
          if (avatarPath != null) {
            deletedImages.add(char.getAvatar(AppEnv.baseUrl));
          }
          for (final entry in processedSprites.entries) {
            deletedImages.add(
              char.sprites.where((s) => s.name == entry.key).firstOrNull?.getPath(AppEnv.baseUrl),
            );
          }
          FileTool.removeList(deletedImages);
        } catch (_) {}
      }
      emit(CharacterFormSuccessState(savedChar));
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.saveCharacter, error: e, stackTrace: st));
      emit(currentState.copy());
    }
  }

  void _onDeleteCharacter(DeleteCharacterEvent event, Emitter<CharacterFormState> emit) async {
    final currentState = state;
    if (currentState is! CharacterFormLoadedState) return;
    emit(CharacterFormLoadingState());
    try {
      try {
        final char = await _repository.getCharacterById(event.id);
        final oldAvatar = char?.getAvatar(AppEnv.supportDir);
        if (oldAvatar != null) await FileTool.remove(oldAvatar);
      } catch (e, st) {
        AppLogger.error('RemoveAvatar error', error: e, stackTrace: st);
      }

      await _repository.deleteCharacter(event.id);
      emit(CharacterDeleteSuccessState());
    } catch (e, st) {
      _notification.add(
        ErrorOccurredEvent(type: ErrType.removeCharacter, error: e, stackTrace: st),
      );
      emit(currentState.copy());
    }
  }

  Future<void> _onExportCard(ExportCardEvent event, Emitter<CharacterFormState> emit) async {
    final currentState = state;
    if (currentState is! CharacterFormLoadedState) return;
    emit(CharacterFormLoadingState());
    try {
      final lorebooks = (event.lorebookIds.isNotEmpty)
          ? await _loreRepository.getLorebooks(event.lorebookIds)
          : <Lorebook>[];
      final character = Char(
        id: -1,
        name: event.name,
        lorebooks: lorebooks,
        appearance: event.appearance,
        personality: event.personality,
        scenario: event.scenario,
        greeting: event.greeting,
        prompt: event.prompt,
        notes: event.notes,
        hiddenPrompt: event.hiddenPrompt,
        type: CharType.user,
        sprites: [],
      );

      Uint8List? avatar = event.avatarFile != null ? await event.avatarFile!.readAsBytes() : null;

      if (avatar == null && event.id != null) {
        final char = await _repository.getCharacterById(event.id!);
        if (char != null) {
          final avatarPath = char.getAvatar(AppEnv.supportDir);
          if (avatarPath != null) {
            avatar = await File(avatarPath).readAsBytes();
          }
        }
      }

      var creatorName = AppEnv.appName;
      try {
        final userCard = await _userCardRepository.getDefaultUserCard();
        if (userCard != null) creatorName = userCard.titleName;
      } catch (_) {}

      final res = await CharacterCardTool.exportCard(
        character: character,
        avatarBytes: avatar,
        userNickname: creatorName,
      );

      emit(
        CharacterFormExportCardSucessState(
          json: res.cardJson,
          image: res.cardPng,
          name: character.name.isNotEmpty ? character.name : 'character_card',
        ),
      );

      emit(currentState.copy());
    } catch (e, st) {
      _notification.add(
        ErrorOccurredEvent(type: ErrType.exportCharacter, error: e, stackTrace: st),
      );
      emit(currentState.copy());
    }
  }
}
