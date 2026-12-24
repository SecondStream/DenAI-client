import 'dart:io';
import 'dart:typed_data';
import 'package:den_ai/application/env.dart';
import 'package:den_ai/application/logger.dart';
import 'package:den_ai/blocs/notify/notify_bloc.dart';
import 'package:den_ai/clients/openai_client.dart';
import 'package:den_ai/consts/consts.dart';
import 'package:den_ai/managers/lore_vector_storage.dart';
import 'package:den_ai/models/char_media.dart';
import 'package:den_ai/repositories/characters_repository.dart';
import 'package:den_ai/repositories/lorebooks_repository.dart';
import 'package:den_ai/repositories/novel_repository.dart';
import 'package:den_ai/repositories/settings_repository.dart';
import 'package:den_ai/repositories/user_cards_repository.dart';
import 'package:den_ai/tools/file_tool.dart';
import 'package:den_ai/tools/novel_archive_tool.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/models/models.dart';

part 'novel_form_event.dart';
part 'novel_form_state.dart';

class NovelFormBloc extends Bloc<NovelFormEvent, NovelFormState> {
  final NovelRepository _repository;
  final LorebooksRepository _loreRepository;
  final CharactersRepository _charactersRepository;
  final UserCardsRepository _userCardsRepository;
  final SettingsRepository _settingsRepository;
  final OpenAIClient _client;
  final NotifyBloc _notification;
  final LoreVectorStorage _vectorStorage;

  NovelFormBloc(
    this._repository,
    this._loreRepository,
    this._charactersRepository,
    this._userCardsRepository,
    this._settingsRepository,
    this._client,
    this._vectorStorage,
    this._notification,
  ) : super(NovelFormInitialState()) {
    on<NovelFormShownEvent>(_onShown);
    on<SubmitNovelFormEvent>(_onSubmitForm);
    on<ExportNovelFormEvent>(_onExportNovel);
    on<DeleteNovelEvent>(_onDeleteNovel);
    on<ImportNovelFormEvent>(_onImportNovel);
  }

  void _onShown(NovelFormShownEvent event, Emitter<NovelFormState> emit) async {
    emit(NovelFormLoadingState());
    try {
      List<Lorebook> allLorebooks = [];
      try {
        allLorebooks = await _loreRepository.getAllLorebooks();
      } catch (e, st) {
        AppLogger.error('getAllLorebooks', error: e, stackTrace: st);
      }

      final novel = event.id != null ? await _repository.getNovelById(event.id!) : null;
      final selectedIds = novel?.lorebooks.map((b) => b.id).toList() ?? [];
      emit(
        NovelFormLoadSuccessState(
          novel: novel,
          allLorebooks: allLorebooks,
          selectedLorebookIds: selectedIds,
        ),
      );
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.load, error: e, stackTrace: st));
      emit(NovelFormLoadSuccessState(allLorebooks: [], selectedLorebookIds: []));
    }
  }

  void _onSubmitForm(SubmitNovelFormEvent event, Emitter<NovelFormState> emit) async {
    final currentState = state;
    if (currentState is! NovelFormLoadSuccessState) return;

    emit(NovelFormLoadingState());

    final avatarFile = event.avatarFile;
    final backgroundFile = event.backgroundFile;
    final novelId = event.id;
    String? avatarPath;
    String? backgroundPath;
    String? crop;
    Novel? novel;
    final oldFiles = <String?>[];

    try {
      if (novelId != null) {
        novel = await _repository.getNovelById(novelId);
        if (novel == null) {
          _notification.add(ErrorOccurredEvent(type: ErrType.save));
          emit(currentState.copy());
          return;
        }
        avatarPath = novel.avatar;
        backgroundPath = novel.background;
        crop = novel.crop;
      }

      if (avatarFile != null || event.cropData != null) {
        crop = event.cropData?.toJsonString();

        if (avatarFile != null) {
          avatarPath = await FileTool.saveAvatar(avatarFile);
          oldFiles.add(novel?.getAvatar(AppEnv.supportDir));
        }
      }
      if (backgroundFile != null) {
        backgroundPath = await FileTool.saveBackground(backgroundFile);
        oldFiles.add(novel?.getBackground(AppEnv.supportDir));
      }

      await _repository.saveNovel(
        id: novelId,
        title: event.title,
        avatar: avatarPath,
        crop: crop,
        background: backgroundPath,
        description: event.description,
        scenario: event.scenario,
        hiddenPrompt: event.hiddenPrompt,
        instructions: event.instructions,
        lorebookIds: event.lorebookIds,
      );

      await FileTool.removeList(oldFiles);
      emit(NovelFormSaveSuccessState());
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.save, error: e, stackTrace: st));
      emit(currentState.copy());
    }
  }

  Future<void> _onExportNovel(ExportNovelFormEvent event, Emitter<NovelFormState> emit) async {
    final currentState = state;
    if (currentState is! NovelFormLoadSuccessState) return;
    emit(NovelFormLoadingState());
    try {
      var novel = currentState.novel;
      final lorebooks = event.lorebookIds.isNotEmpty
          ? await _loreRepository.getLorebooks(event.lorebookIds)
          : <Lorebook>[];
      if (novel != null) {
        novel = novel.copyWith(
          title: event.title,
          description: event.description,
          scenario: event.scenario,
          hiddenPrompt: event.hiddenPrompt,
          instructions: event.instructions,
          lorebooks: lorebooks,
        );
      } else {
        novel = Novel(
          id: event.id ?? -1,
          title: event.title,
          description: event.description,
          scenario: event.scenario,
          instructions: event.instructions,
          hiddenPrompt: event.hiddenPrompt,
          lorebooks: lorebooks,
          locations: [],
        );
      }

      final defCard = await _userCardsRepository.getDefaultUserCard();
      final creatorName = defCard?.titleName ?? AppEnv.appName;
      final charIds = novel.locations.map((e) => e.character?.id).nonNulls.toList();
      final media = await _charactersRepository.getMediaByCharIds(charIds);
      final arrayBytes = await NovelArchiveTool.exportNovel(
        novel: novel,
        creatorName: creatorName,
        media: media,
        overrideCoverFile: event.avatarFile,
        overrideBgFile: event.backgroundFile,
      );

      emit(
        NovelFormExportSuccessState(
          name: novel.title.isNotEmpty ? novel.title : 'exported_novel',
          arrayBytes: arrayBytes,
        ),
      );

      emit(currentState.copy());
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.export, error: e, stackTrace: st));
      emit(currentState.copy());
    }
  }

  Future<void> _onImportNovel(ImportNovelFormEvent event, Emitter<NovelFormState> emit) async {
    final currentState = state;
    if (currentState is! NovelFormLoadSuccessState) return;

    emit(NovelFormLoadingState());

    try {
      final bytes = await event.archive.readAsBytes();
      final bundle = NovelArchiveTool.importNovel(bytes);

      Map<String, int> characterIdsByKey = {};

      for (final importedChar in bundle.characters) {
        final tmpFiles = <String?>[];
        try {
          final avatarPath = importedChar.avatarBytes != null
              ? await FileTool.saveAvatarBytes(importedChar.avatarBytes!, '.png')
              : null;
          tmpFiles.add(avatarPath);
          final importedData = importedChar.cardData;

          final sprites = importedChar.media.where((m) => m.type == MediaType.sprite.name);
          final spritesByName = <String, String>{};

          for (final sprite in sprites) {
            final spritePath = await FileTool.saveSpriteBytes(sprite.bytes, sprite.ext);
            tmpFiles.add(spritePath);
            spritesByName[sprite.name] = spritePath;
          }
          if (spritesByName.isNotEmpty && !spritesByName.containsKey(Consts.defaultEmotion)) {
            final firstSprite = spritesByName.values.first;
            final firstFile = await FileTool.getFile(firstSprite, from: AppEnv.baseUrl);
            if (firstFile != null) {
              spritesByName[Consts.defaultEmotion] = await FileTool.saveSprite(firstFile);
              tmpFiles.add(spritesByName[Consts.defaultEmotion]);
            }
          }

          final char = await _charactersRepository.saveCharacter(
            name: importedData.name,
            title: importedData.title,
            avatarPath: avatarPath,
            appearance: importedData.description,
            personality: importedData.personality,
            scenario: importedData.scenario,
            greeting: importedData.greeting,
            prompt: importedData.instructions,
            notes: importedData.notes,
            hiddenPrompt: importedChar.hiddenPrompt,
            lorebookIds: [],
            spritePaths: spritesByName,
            cropData: null,
          );

          characterIdsByKey[importedChar.key] = char.id;
        } catch (_) {
          if (tmpFiles.isNotEmpty) FileTool.removeList(tmpFiles, from: AppEnv.baseUrl);
          rethrow;
        }
      }

      final bookIds = <int>[];

      if (event.loreActive) {
        try {
          final booksToImport = bundle.lorebooks.take(3);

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
          AppLogger.error('Import novel lorebook', error: e, stackTrace: st);
        }
      }

      final tmpFiles = <String?>[];
      late int novelId;
      try {
        final avatarPath = bundle.coverBytes != null
            ? await FileTool.saveAvatarBytes(bundle.coverBytes!, bundle.coverExt ?? '.webp')
            : null;

        tmpFiles.add(avatarPath);

        final backgroundPath = bundle.backgroundBytes != null
            ? await FileTool.saveBackgroundBytes(
                bundle.backgroundBytes!,
                bundle.backgroundExt ?? '.webp',
              )
            : null;

        tmpFiles.add(backgroundPath);

        novelId = await _repository.saveNovel(
          title: bundle.title,
          description: bundle.description,
          scenario: bundle.scenario,
          hiddenPrompt: bundle.hiddenPrompt,
          instructions: bundle.instructions,
          avatar: avatarPath,
          background: backgroundPath,
          lorebookIds: bookIds,
        );
      } catch (_) {
        if (tmpFiles.isNotEmpty) FileTool.removeList(tmpFiles, from: AppEnv.baseUrl);
        rethrow;
      }

      for (final importedLoc in bundle.locations) {
        final tmpFiles = <String?>[];

        try {
          final avatarPath = importedLoc.coverBytes != null
              ? await FileTool.saveAvatarBytes(
                  importedLoc.coverBytes!,
                  importedLoc.coverExt ?? '.webp',
                )
              : null;

          tmpFiles.add(avatarPath);

          final backgroundPath = importedLoc.backgroundBytes != null
              ? await FileTool.saveBackgroundBytes(
                  importedLoc.backgroundBytes!,
                  importedLoc.backgroundExt ?? '.webp',
                )
              : null;

          tmpFiles.add(backgroundPath);

          await _repository.saveLocation(
            novelId: novelId,
            characterId: importedLoc.characterKey != null
                ? characterIdsByKey[importedLoc.characterKey]
                : null,
            title: importedLoc.title,
            avatar: avatarPath,
            background: backgroundPath,
            greeting: importedLoc.greeting,
            description: importedLoc.description,
            scenario: importedLoc.scenario,
            hiddenPrompt: importedLoc.hiddenPrompt,
            instructions: importedLoc.instructions,
            publicKnowledge: importedLoc.publicKnowledge,
            isPublic: importedLoc.isPublic,
            isInitial: importedLoc.isInitial,
            isSocial: importedLoc.isSocial,
          );
        } catch (_) {
          if (tmpFiles.isNotEmpty) FileTool.removeList(tmpFiles, from: AppEnv.baseUrl);
          rethrow;
        }
      }

      emit(NovelFormSaveSuccessState());
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.load, error: e, stackTrace: st));
      emit(currentState.copy());
    }
  }

  void _onDeleteNovel(DeleteNovelEvent event, Emitter<NovelFormState> emit) async {
    final currentState = state;
    if (currentState is! NovelFormLoadSuccessState) return;
    emit(NovelFormLoadingState());

    try {
      final result = await _repository.deleteNovel(event.id);

      try {
        await FileTool.removeList(result.imagePaths, from: AppEnv.supportDir);
        for (final sId in result.sessionIds) {
          _vectorStorage.deleteNovelVectors(sId);
        }
      } catch (e, st) {
        AppLogger.error('Remove novel vectors', error: e, stackTrace: st);
      }

      emit(NovelFormDeleteSuccessState());
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.remove, error: e, stackTrace: st));
      emit(currentState.copy());
    }
  }
}
