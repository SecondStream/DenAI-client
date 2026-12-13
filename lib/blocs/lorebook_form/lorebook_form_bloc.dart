import 'dart:io';
import 'package:den_ai/application/env.dart';
import 'package:den_ai/application/logger.dart';
import 'package:den_ai/blocs/notify/notify_bloc.dart';
import 'package:den_ai/managers/lore_vector_storage.dart';
import 'package:den_ai/repositories/lorebooks_repository.dart';
import 'package:den_ai/tools/file_tool.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/models/models.dart';

part 'lorebook_form_event.dart';
part 'lorebook_form_state.dart';

class LorebookFormBloc extends Bloc<LorebookFormEvent, LorebookFormState> {
  final LorebooksRepository _repository;
  final NotifyBloc _notification;
  final LoreVectorStorage _vectorStorage;

  LorebookFormBloc(this._repository, this._vectorStorage, this._notification) : super(LorebookFormInitialState()) {
    on<LorebookFormShownEvent>(_onShown);
    on<SubmitLorebookFormEvent>(_onSubmitForm);
    on<DeleteLorebookEvent>(_onDeleteLorebook);
  }

  void _onShown(LorebookFormShownEvent event, Emitter<LorebookFormState> emit) async {
    emit(LorebookFormLoadingState());
    try {
      final book = event.id != null ? await _repository.getLorebook(event.id!) : null;
      emit(LorebookFormSuccessState(lorebook: book));
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.load, error: e, stackTrace: st));
      emit(LorebookFormSuccessState());
    }
  }

  void _onSubmitForm(SubmitLorebookFormEvent event, Emitter<LorebookFormState> emit) async {
    final currentState = state;
    if (currentState is! LorebookFormSuccessState) return;

    emit(LorebookFormLoadingState());
    String? coverPath;
    if (event.coverFile != null) {
      coverPath = await FileTool.saveAvatar(event.coverFile!);
    }

    if (event.id != null && coverPath != null) {
      try {
        final book = await _repository.getLorebook(event.id!);
        final oldAvatar = book.getAvatar(AppEnv.supportDir);
        if (oldAvatar != null) await FileTool.remove(oldAvatar);
      } catch (e, st) {
        AppLogger.error('RemoveAvatar error', error: e, stackTrace: st);
      }
    }
    try {
      await _repository.saveLorebook(
        id: event.id,
        name: event.name,
        about: event.about,
        coverPath: coverPath,
        cropData: event.cropData,
      );
      emit(LorebookFormSaveSuccessState());
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.saveLorebook, error: e, stackTrace: st));
      emit(currentState.copy());
    }
  }

  void _onDeleteLorebook(DeleteLorebookEvent event, Emitter<LorebookFormState> emit) async {
    final currentState = state;
    if (currentState is! LorebookFormSuccessState) return;
    emit(LorebookFormLoadingState());
    try {
      try {
        final book = await _repository.getLorebook(event.id);
        final oldAvatar = book.getAvatar(AppEnv.supportDir);
        if (oldAvatar != null) await FileTool.remove(oldAvatar);
      } catch (e, st) {
        AppLogger.error('RemoveAvatar error', error: e, stackTrace: st);
      }

      await _repository.deleteLorebook(event.id);
      try {
        await _vectorStorage.deleteLoreVectors(event.id);
      } catch (e, st) {
        AppLogger.error('Remove vectors', error: e, stackTrace: st);
      }
      emit(LorebookFormDeleteSuccessState());
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.deleteLorebook, error: e, stackTrace: st));
      emit(currentState.copy());
    }
  }
}
