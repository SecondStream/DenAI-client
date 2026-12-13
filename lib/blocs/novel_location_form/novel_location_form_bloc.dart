import 'dart:async';
import 'dart:io';
import 'package:den_ai/application/env.dart';
import 'package:den_ai/application/logger.dart';
import 'package:den_ai/blocs/notify/notify_bloc.dart';
import 'package:den_ai/repositories/characters_repository.dart';
import 'package:den_ai/repositories/novel_repository.dart';
import 'package:den_ai/tools/file_tool.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/models/models.dart';

part 'novel_location_form_event.dart';
part 'novel_location_form_state.dart';

class NovelLocationFormBloc extends Bloc<NovelLocationFormEvent, NovelLocationFormState> {
  final NovelRepository _repository;
  final CharactersRepository _charactersRepository;
  final NotifyBloc _notification;

  NovelLocationFormBloc(this._repository, this._charactersRepository, this._notification)
    : super(NovelLocationFormInitialState()) {
    on<NovelLocationFormShownEvent>(_onShown);
    on<SubmitNovelLocationFormEvent>(_onSubmitForm);
    on<DeleteNovelLocationEvent>(_onDeleteNovel);
    on<CharacterChangedNovelLocationFormEvent>(_onCharacterChanged);
    on<InitialChangedNovelLocationFormEvent>(_onInitialChanged);
    on<PublicChangedNovelLocationFormEvent>(_onPublicChanged);
    on<SocialChangedNovelLocationFormEvent>(_onSocialChanged);
  }

  void _onShown(NovelLocationFormShownEvent event, Emitter<NovelLocationFormState> emit) async {
    emit(NovelLocationFormLoadingState());
    try {
      final location = event.id != null ? await _repository.getLocationById(event.id!) : null;
      final characters = await _charactersRepository.getCharacters();
      final usedCharacters = await _repository.getUsedCharactersMap(
        event.novelId,
        excludeLocationId: location?.id,
      );
      emit(
        NovelLocationFormSuccessState(
          novelId: event.novelId,
          location: location,
          selectedCharacter: location?.character,
          isPublic: location?.isPublic ?? true,
          isInitial: location?.isInitial ?? false,
          isSocial: location?.isSocial ?? false,
          allCharacters: characters,
          usedCharacters: usedCharacters,
        ),
      );
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.load, error: e, stackTrace: st));
      emit(NovelLocationFormSuccessState(novelId: event.novelId));
    }
  }

  Future<void> _onSubmitForm(
    SubmitNovelLocationFormEvent event,
    Emitter<NovelLocationFormState> emit,
  ) async {
    final currentState = state;
    if (currentState is! NovelLocationFormSuccessState) return;

    emit(NovelLocationFormLoadingState());

    final avatarFile = event.avatarFile;
    final backgroundFile = event.backgroundFile;
    final locationId = event.id;
    String? avatarPath;
    String? backgroundPath;
    String? crop;
    NovelLocation? location;
    final oldFiles = <String?>[];
    final newFiles = <String?>[];

    try {
      if (locationId != null) {
        location = await _repository.getLocationById(locationId);
        if (location == null) {
          _notification.add(ErrorOccurredEvent(type: ErrType.save));
          emit(currentState.copyWith());
          return;
        }
        avatarPath = location.avatar;
        backgroundPath = location.background;
        crop = location.crop;
      }

      if (avatarFile != null || event.cropData != null) {
        crop = event.cropData?.toJsonString();

        if (avatarFile != null) {
          avatarPath = await FileTool.saveAvatar(avatarFile);
          newFiles.add(avatarPath);
          oldFiles.add(location?.getAvatar(AppEnv.supportDir));
        }
      }

      if (backgroundFile != null) {
        backgroundPath = await FileTool.saveBackground(backgroundFile);
        newFiles.add(backgroundPath);
        oldFiles.add(location?.getBackground(AppEnv.supportDir));
      }

      await _repository.saveLocation(
        id: locationId,
        novelId: event.novelId,
        characterId: event.characterId,
        title: event.title,
        avatar: avatarPath,
        crop: crop,
        background: backgroundPath,
        greeting: event.greeting,
        description: event.description,
        scenario: event.scenario,
        hiddenPrompt: event.hiddenPrompt,
        instructions: event.instructions,
        publicKnowledge: event.publicKnowledge,
        isPublic: event.isPublic,
        isInitial: event.isInitial,
        isSocial: event.isSocial,
        parentId: event.parentId,
      );

      await FileTool.removeList(oldFiles);
      emit(NovelLocationFormSaveSuccessState());
    } catch (e, st) {
      await FileTool.removeList(newFiles);
      _notification.add(ErrorOccurredEvent(type: ErrType.save, error: e, stackTrace: st));
      emit(currentState.copyWith());
    }
  }

  void _onDeleteNovel(DeleteNovelLocationEvent event, Emitter<NovelLocationFormState> emit) async {
    final currentState = state;
    if (currentState is! NovelLocationFormSuccessState) return;
    emit(NovelLocationFormLoadingState());
    try {
      final result = await _repository.deleteLocation(event.id);

      try {
        await FileTool.removeList(result, from: AppEnv.supportDir);
      } catch (e, st) {
        AppLogger.error('Remove novel vectors', error: e, stackTrace: st);
      }

      emit(NovelLocationFormDeleteSuccessState());
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.deleteLorebook, error: e, stackTrace: st));
      emit(currentState.copyWith());
    }
  }

  Future<void> _onCharacterChanged(
    CharacterChangedNovelLocationFormEvent event,
    Emitter<NovelLocationFormState> emit,
  ) async {
    final currentState = state;
    if (currentState is! NovelLocationFormSuccessState) return;
    final isSocial = event.character != null ? false : currentState.isSocial;
    emit(
      currentState.copyWith(
        selectedCharacter: event.character,
        resetChar: event.character == null,
        isSocial: isSocial,
      ),
    );
  }

  Future<void> _onInitialChanged(
    InitialChangedNovelLocationFormEvent event,
    Emitter<NovelLocationFormState> emit,
  ) async {
    final currentState = state;
    if (currentState is! NovelLocationFormSuccessState) return;
    emit(currentState.copyWith(isInitial: event.value));
  }

  Future<void> _onPublicChanged(
    PublicChangedNovelLocationFormEvent event,
    Emitter<NovelLocationFormState> emit,
  ) async {
    final currentState = state;
    if (currentState is! NovelLocationFormSuccessState) return;
    emit(currentState.copyWith(isPublic: event.value));
  }

  Future<void> _onSocialChanged(
    SocialChangedNovelLocationFormEvent event,
    Emitter<NovelLocationFormState> emit,
  ) async {
    final currentState = state;
    if (currentState is! NovelLocationFormSuccessState) return;
    emit(currentState.copyWith(isSocial: event.value));
  }
}
