import 'dart:io';
import 'package:den_ai/application/env.dart';
import 'package:den_ai/application/logger.dart';
import 'package:den_ai/blocs/notify/notify_bloc.dart';
import 'package:den_ai/managers/lore_vector_storage.dart';
import 'package:den_ai/repositories/lorebooks_repository.dart';
import 'package:den_ai/repositories/novel_repository.dart';
import 'package:den_ai/tools/file_tool.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/models/models.dart';

part 'novel_form_event.dart';
part 'novel_form_state.dart';

class NovelFormBloc extends Bloc<NovelFormEvent, NovelFormState> {
  final NovelRepository _repository;
  final LorebooksRepository _loreRepository;
  final NotifyBloc _notification;
  final LoreVectorStorage _vectorStorage;

  NovelFormBloc(this._repository, this._loreRepository, this._vectorStorage, this._notification)
    : super(NovelFormInitialState()) {
    on<NovelFormShownEvent>(_onShown);
    on<SubmitNovelFormEvent>(_onSubmitForm);
    on<DeleteNovelEvent>(_onDeleteNovel);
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
